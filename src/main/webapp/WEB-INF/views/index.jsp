<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Table Generator</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; }
        .container { max-width: 800px; margin-top: 60px; }
        .card { border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.1); }
        .card-header { background-color: #4f46e5; color: white; border-radius: 12px 12px 0 0 !important; }
        pre { background: #1e1e1e; color: #d4d4d4; padding: 20px; border-radius: 8px; font-size: 14px; white-space: pre-wrap; }
        .btn-primary { background-color: #4f46e5; border-color: #4f46e5; }
        .btn-primary:hover { background-color: #4338ca; border-color: #4338ca; }
    </style>
</head>
<body>
<div class="container">
    <div class="card">
        <div class="card-header p-4">
            <h4 class="mb-0">🤖 AI Table Generator</h4>
            <small>자연어로 테이블을 설명하면 CREATE TABLE SQL을 생성해드립니다</small>
        </div>
        <div class="card-body p-4">
            <form method="post" action="/generate">
                <div class="mb-3">
                    <label class="form-label fw-bold">테이블 설명</label>
                    <textarea class="form-control" name="userInput" rows="3"
                              placeholder="예) 학생 관리 테이블 만들어줘 (이름, 학번, 학과, 학년, 이메일 포함)"
                    ><c:out value="${userInput}"/></textarea>
                </div>
                <button type="submit" class="btn btn-primary px-4">SQL 생성</button>
            </form>

            <c:if test="${not empty error}">
                <div class="alert alert-danger mt-4">${error}</div>
            </c:if>

            <c:if test="${not empty sql}">
                <div class="mt-4">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h6 class="mb-0 fw-bold">생성된 SQL</h6>
                        <button class="btn btn-sm btn-outline-secondary" onclick="copySQL()">복사</button>
                    </div>
                    <pre id="sqlResult"><c:out value="${sql}"/></pre>
                </div>
            </c:if>
        </div>
    </div>
</div>

<script>
function copySQL() {
    const text = document.getElementById('sqlResult').innerText;
    navigator.clipboard.writeText(text).then(() => alert('복사됐어!'));
}
</script>
</body>
</html>
