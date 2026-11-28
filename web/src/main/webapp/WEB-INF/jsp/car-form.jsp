<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Форма заполнения машины</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jsp/header.jsp" %>

<c:set var="currentId" value="${not empty car.id ? car.id : param.id}" />

<c:choose>
    <c:when test="${not empty currentId}">
        <c:set var="pageTitle" value="Изменение машины" />
        <c:set var="formAction" value="change" />
        <c:set var="buttonText" value="Изменить" />
    </c:when>
    <c:otherwise>
        <c:set var="pageTitle" value="Создание машины" />
        <c:set var="formAction" value="create" />
        <c:set var="buttonText" value="Создать" />
    </c:otherwise>
</c:choose>


<%@ include file="/WEB-INF/jsp/validation-error.jsp"%>


<h1>${pageTitle}</h1>
<form action="${contextPath}/cars" method="post">
    <c:set var="brand" value="${param.brand}"/>
    <c:set var="model" value="${param.model}"/>
    <c:set var="year" value="${param.year}"/>
    <c:set var="licensePlate" value="${param.licensePlate}"/>

    <c:if test="${not empty currentId}">
        <input type="hidden" name="id" value="${currentId}">
    </c:if>

    <input type="hidden" name="action" value="${formAction}">

    <label for="brand">Брэнд</label>
    <input type="text" id="brand" name="brand" value="<c:out value="${empty brand ? car.brand : brand}"/>">

    <label for="model">Модель</label>
    <input type="text" id="model" name="model" value = "<c:out value="${empty model ? car.model : model}"/>">

    <label for="year">Год выпуска</label>
    <input type="text" id="year" name="year" value="<c:out value="${empty year ? car.year : year}"/>">

    <label for="licensePlate">Номерной знак</label>
    <input type="text" id="licensePlate" name="licensePlate" value = "<c:out value="${empty licensePlate ? car.licensePlate : licensePlate}"/>">

    <c:set var="currentOwnerId" value="${not empty param.ownerId ? param.ownerId : car.ownerId}"/>
    <select class="ownerId-select" name="ownerId">
        <option value="">---Выберите владельца---</option>
        <c:forEach var="client" items="${clients}">
            <option value="${client.id}" ${client.id == currentOwnerId ? "selected" : ""}>
                <c:out value="${client.name}"/>
                (<c:out value="${client.phone}"/>)
            </option>
        </c:forEach>
    </select>


    <button type="submit">${buttonText}</button>


    <c:set var="backOwnerId" value="${not empty param.ownerId ? param.ownerId : car.ownerId}" />

    <c:choose>
        <c:when test="${not empty backOwnerId}">
            <a href="${contextPath}/cars?ownerId=${backOwnerId}">Отмена</a>
        </c:when>
        <c:otherwise>
            <a href="${contextPath}/cars">Отмена</a>
        </c:otherwise>
    </c:choose>

</form>

</body>


</html>