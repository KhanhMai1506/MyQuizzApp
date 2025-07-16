//
//  PDFImportViewModel.swift
//  MyQuizzApp
//
//  Created by Doãn Khánh Mai on 8/7/25.
//

import SwiftUI
import SwiftData
import PDFKit
import Observation

@Observable
@MainActor
class PDFImportViewModel {
     var showAlert: Bool = false
     var alertMessage: String = ""
    
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func handleImport(result: Result<[URL], Error>) {
        Task {
            do {
                // Lấy file đầu tiên từ mảng URL
                guard let pickedUrl = try result.get().first else {
                    show("Không có file nào được chọn!")
                    return
                }
                // Mở quyền truy cập security-scoped resource nếu cần
                let didStartAccessing = pickedUrl.startAccessingSecurityScopedResource()
                defer {
                    if didStartAccessing {
                        pickedUrl.stopAccessingSecurityScopedResource()
                    }
                }
                // Copy file về thư mục tạm của app
                let fileManager = FileManager.default
                let tempUrl = fileManager.temporaryDirectory.appendingPathComponent(pickedUrl.lastPathComponent)
                if fileManager.fileExists(atPath: tempUrl.path) {
                    try? fileManager.removeItem(at: tempUrl)
                }
                try fileManager.copyItem(at: pickedUrl, to: tempUrl)
                // Gọi hàm xử lý file từ tempUrl
                let (savePath, question) = try importPDF(from: tempUrl)
                // Tạo QuizSet từ kết quả
                let quizSet = QuizSet(title: pickedUrl.lastPathComponent, pdfFilePath: savePath, questions: question)
                // Lưu vào SwiftData
                context.insert(quizSet)
                try context.save()
                show("Đã import: \(question.count) câu hỏi!")
            } catch let importError as ImportError {
                show(importError.errorDescription ?? "Lỗi không xác định khi import file PDF")
            } catch {
                show("Lỗi hệ thống: \(error.localizedDescription)")
            }
        }
    }
    
    private func show(_ message: String) {
        alertMessage = message
        showAlert = true
    }
    
    /// Mark: Hàm chính: Đọc PDF, parse và lưu file
    private func importPDF(from originalURL: URL) throws -> (savePath: String, questions: [Question]) {
        // 1. Kiểm tra đuôi file
        guard originalURL.pathExtension.lowercased() == "pdf" else {
            throw ImportError.invalidFileType
        }
        
        // 2. Kiểm tra file tồn tại
        let fileManager = FileManager.default
        guard fileManager.fileExists(atPath: originalURL.path) else {
            print("File không tồn tại tại đường dẫn: \(originalURL.path)")
            throw ImportError.unreadablePDF
        }
        
        // 3. Đọc nội dung file bằng PDFKit
        guard let pdf = PDFDocument(url: originalURL) else {
            print("Không thể khởi tạo PDFDocument với đường dẫn: \(originalURL.path)")
            print("Có thể file không phải PDF thực sự, hoặc file bị lỗi, hoặc là PDF dạng ảnh (scan)")
            throw ImportError.unreadablePDF
        }
        
        // 4. Nối nội dung các trang lại
        var fullText = ""
        for i in 0..<pdf.pageCount {
            if let page = pdf.page(at: i), let text = page.string {
                fullText += text + "\n"
            }
        }
        if fullText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            print("PDF là dạng ảnh scan hoặc không có text, không thể parse!")
            throw ImportError.unreadablePDF
        }
        
        // 5. Parse nội dung thành câu hỏi
        let parsedQuestions = PDFParse.parse(text: fullText)
        // Sắp xếp lại theo số thứ tự trong content
        let sortedQuestions = parsedQuestions.sorted {
            func extractNumber(_ content: String) -> Int {
                // Tìm số đầu tiên sau từ 'Câu '
                let pattern = #"Câu\s*(\d+)"#
                if let regex = try? NSRegularExpression(pattern: pattern),
                   let match = regex.firstMatch(in: content, options: [], range: NSRange(location: 0, length: content.utf16.count)),
                   let range = Range(match.range(at: 1), in: content) {
                    return Int(content[range]) ?? 0
                }
                return 0
            }
            return extractNumber($0.content) < extractNumber($1.content)
        }
        guard !sortedQuestions.isEmpty else {
            throw ImportError.emptyQuestionSet
        }
        
        // 6. Tạo thư mục ImportedPDF trong Documents
        let docsUrl = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let folderUrl = docsUrl.appendingPathComponent("ImportedPDF")
        
        if !fileManager.fileExists(atPath: folderUrl.path) {
            try fileManager.createDirectory(at: folderUrl, withIntermediateDirectories: true)
        }
        
        // 7. Copy file PDF vào thư mục đó
        let destURL = folderUrl.appendingPathComponent(originalURL.lastPathComponent)
        
        if fileManager.fileExists(atPath: destURL.path) {
            try fileManager.removeItem(at: destURL)
        }
        
        try fileManager.copyItem(at: originalURL, to: destURL)
        
        // 8. Trả về đường dẫn và mảng câu hỏi
        return (destURL.path, sortedQuestions)
    }
}
