<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Форма клиента</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jsp/header.jsp" %>

<c:set var="curId" value="${not empty client.id ? client.id : param.id}" />

<c:choose>
    <c:when test="${not empty curId}">
        <c:set var="pageTitle" value="Изменение клиента" />
        <c:set var="formAction" value="change" />
        <c:set var="buttonText" value="Изменить" />
    </c:when>
    <c:otherwise>
        <c:set var="pageTitle" value="Добавление клиента" />
        <c:set var="formAction" value="create" />
        <c:set var="buttonText" value="Добавить" />
    </c:otherwise>
</c:choose>




    <div class="page-center">
        <%@ include file="/WEB-INF/jsp/validation-error.jsp"%>
        <div class="form-card">
            <h1 class="form-card__title">${pageTitle}</h1>
            <form action="${contextPath}/clients" method="post">

                <c:if test="${not empty curId}">
                    <input type="hidden" name="id" value="${curId}">
                </c:if>

                <input type="hidden" name="action" value="${formAction}">

                <div class="form-group">
                    <label for="client-name">Имя</label>
                    <input type="text" id="client-name" name="clientName" value="<c:out value="${empty param.clientName ? client.name : param.clientName}"/>">
                </div>

                <div class="form-group">
                    <label for="client-phone">Телефон</label>
                    <input type="text" id="client-phone" name="clientPhone" value = "<c:out value="${empty param.clientPhone ? client.phone : param.clientPhone}"/>">
                </div>


                <div class="form-actions">
                    <button class="form-actions__submit" type="submit">${buttonText}</button>
                    <a class="form-actions__decline" href="${contextPath}/clients">Отмена</a>
                </div>
            </form>
        </div>
    </div>
</body>


</html>