<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Не найдено</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>

<c:set var="lastSegment" value="${uri.substring(uri.lastIndexOf('/')+1)}"/>

<c:set var="errorCode" value="${pageContext.response.status}"/>


<body>
    <%@ include file="/WEB-INF/jsp/header.jsp" %>
    <div class="error-box">
        <h1 class="error-box__code">${errorCode}</h1>
        <h2 class="error-box__title">
            <c:choose>
                <c:when test="${errorCode==404}">
                    Страница не найдена
                </c:when>
                <c:when test="${errorCode==400}">
                    Некорректный ввод данных
                </c:when>
                <c:otherwise>
                    Неизвестная ошибка (${errorCode})
                </c:otherwise>
            </c:choose>
        </h2>
        <p class="error-box__text">
            <c:out value="${error}"/>
        </p>
        <c:choose>
            <c:when test="${lastSegment == 'mechanics' || lastSegment == 'clients' || lastSegment == 'cars' || lastSegment == 'orders'}">
                <a class="error-box__btn" href="${contextPath}/${lastSegment}">Вернуться назад</a>
            </c:when>
            <c:otherwise>
                <a class="error-box__btn" href="${contextPath}/home">Вернуться на главную</a>
            </c:otherwise>
        </c:choose>
    </div>
</body>


</html>