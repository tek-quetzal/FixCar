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

<c:url value="/cars" var="backMainUrl">
    <c:if test="${not empty param.filterOwnerId}"><c:param name="filterOwnerId" value="${param.filterOwnerId}"/></c:if>
</c:url>



<c:set var="currentId" value="${not empty car.id ? car.id : param.id}" />

<c:choose>
    <c:when test="${not empty currentId}">
        <c:set var="pageTitle" value="Изменение машины" />
        <c:set var="formAction" value="change" />
        <c:set var="buttonText" value="Изменить" />
    </c:when>
    <c:otherwise>
        <c:set var="pageTitle" value="Добавление машины" />
        <c:set var="formAction" value="create" />
        <c:set var="buttonText" value="Добавить" />
    </c:otherwise>
</c:choose>



    <div class="page-center">
        <%@ include file="/WEB-INF/jsp/validation-error.jsp"%>
        <div class="form-card">
            <h1 class="form-card__title">${pageTitle}</h1>
            <form class="form-card__body" action="${contextPath}/cars" method="post">

                <c:if test="${not empty currentId}">
                    <input type="hidden" name="id" value="${currentId}">
                </c:if>

                <input type="hidden" name="action" value="${formAction}">
                <input type="hidden" name="filterOwnerId" value="${param.filterOwnerId}">

                <div class="form-group">
                    <label for="brand">Брэнд</label>
                    <input type="text" id="brand" name="brand" value="<c:out value="${empty param.brand ? car.brand : param.brand}"/>">
                </div>

                <div class="form-group">
                    <label for="model">Модель</label>
                    <input type="text" id="model" name="model" value = "<c:out value="${empty param.model ? car.model : param.model}"/>">
                </div>

                <div class="form-group">
                    <label for="year">Год выпуска</label>
                    <input type="text" id="year" name="year" value="<c:out value="${empty param.year ? car.year : param.year}"/>">
                </div>
                <div class="form-group">
                    <label for="licensePlate">Номерной знак</label>
                    <input type="text" id="licensePlate" name="licensePlate" value = "<c:out value="${empty param.licensePlate ? car.licensePlate : param.licensePlate}"/>">
                </div>

                <div class="form-group">
                    <c:set var="currentOwnerId" value="${not empty param.ownerId ? param.ownerId : car.ownerId}"/>
                    <label class="form-label" for="ownerId">Владелец</label>
                        <select class="ownerId-select" name="ownerId" id="ownerId">
                            <option value="">Выберите владельца</option>
                            <c:forEach var="client" items="${clients}">
                                <option value="${client.id}" ${client.id == currentOwnerId ? "selected" : ""}>
                                    <c:out value="${client.name}"/>
                                    (<c:out value="${client.phone}"/>)
                                </option>
                            </c:forEach>
                        </select>
                </div>

                <div class="form-actions">
                    <button class="form-actions__submit" type="submit">${buttonText}</button>
                    <a class="form-actions__decline" href="${backMainUrl}">Отмена</a>
                </div>
            </form>
        </div>
    </div>

</body>


</html>