import Foundation

enum FileTransferError: Error {
    case noConnection
    case lowBandwidth
    case fileNotFound
}

class Case {
    var connectionOk:Bool 
    var connectionSpeed:Double
    var fileFound:Bool 
    init(connectionOk:Bool, connectionSpeed:Double, fileFound:Bool) {
        self.connectionOk = connectionOk
        self.connectionSpeed = connectionSpeed
        self.fileFound = fileFound
    }
}

func fileTransfer(c: Case) throws {
    guard c.connectionOk else {
        throw FileTransferError.noConnection
    }
    guard c.connectionSpeed > 30 else {
        throw FileTransferError.lowBandwidth
    }
    guard c.fileFound else {
        throw FileTransferError.fileNotFound
    }
}

func sendFile(c: Case) -> String {
    do {
        try fileTransfer(c: c)
    } catch FileTransferError.noConnection {
        return "❌No Network Connection"
    } catch FileTransferError.lowBandwidth {
        return "❌File Transfer Speed too low"
    } catch FileTransferError.fileNotFound {
        return "❌File not Found"
    } catch {
        return "❌Unkown error"
    }

    return "✅Successful transfer"
}


var caseSuite:[Case] = []

for connectionOk in [true, false] {
    for fileFound in [true, false] {
        for connectionSpeed:Double in [10, 100] {
            caseSuite.append(Case(connectionOk:connectionOk, connectionSpeed:connectionSpeed, fileFound:fileFound),)
        }
    }
}

for c in caseSuite {
    print("c.connectionOk:\(c.connectionOk)\tc.fileFound:\(c.fileFound)\tc.connectionSpeed:\(c.connectionSpeed)\tsendFile-> \(sendFile(c: c))")
}

func sendFileWithDefer(c: Case) -> String {
    // 无论成功、任何throw、任何return，都会执行清理
    defer {
        print("🧹执行清理：关闭连接、删除临时文件")
    }

    do {
        try fileTransfer(c:c)
            return "✅传输成功"
    } catch {
        return "❌传输失败"
    }
}

print("--------------")

for c in caseSuite {
    print("c.connectionOk:\(c.connectionOk)\tc.fileFound:\(c.fileFound)\tc.connectionSpeed:\(c.connectionSpeed)\tsendFile-> \(sendFileWithDefer(c: c))")
}
