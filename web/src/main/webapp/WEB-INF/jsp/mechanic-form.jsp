<%@ page contentType="text/html" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>

<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Форма заполнения механика</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>


<body>
<%@ include file="/WEB-INF/jsp/header.jsp" %>
<c:set var="currentId" value="${not empty mechanic.id ? mechanic.id : param.mechanicId}"/>

<c:choose>
    <c:when test="${not empty currentId}">
        <c:set var="pageTitle" value="Изменение механика" />
        <c:set var="formAction" value="change"/>
        <c:set var="buttonText" value="Изменить"/>
    </c:when>
    <c:otherwise>
        <c:set var="pageTitle" value="Добавление механика" />
        <c:set var="formAction" value="create"/>
        <c:set var="buttonText" value="Добавить"/>
    </c:otherwise>
</c:choose>


<div class="page-center">
    <%@ include file="/WEB-INF/jsp/validation-error.jsp" %>

    <div class="form-card">
        <h1 class="form-card__title">${pageTitle}</h1>
        <form  class="form-card__body" action="${contextPath}/mechanics" method="post">

            <c:if test="${not empty currentId}">
                <input type="hidden" name="mechanicId" value="${currentId}">
            </c:if>

            <input type="hidden" name="action" value="${formAction}">

            <div class="form-group">
                <label for="mechanic-name">Имя</label>
                <input type="text" id="mechanic-name" name="mechanicName"
                       value="<c:out value='${empty mechanic.name ? param.mechanicName : mechanic.name}'/>">
            </div>

            <div class="form-group">
                <label for="mechanic-specialization">Специализация</label>
                <input type="text" id="mechanic-specialization" name="mechanicSpecialization"
                       value="<c:out value='${empty mechanic.specialization ? param.mechanicSpecialization : mechanic.specialization}'/>">
            </div>

            <div class="form-actions">
                <button class="form-actions__submit" type="submit">${buttonText}</button>
                <a class="form-actions__decline"  href="${contextPath}/mechanics">Отмена</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>