<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Форма заполнения заказа</title>
    <link rel="stylesheet" href="${contextPath}/css/style.css">
</head>
<body>


<c:url value="/orders" var="backMainUrl">
    <%@include file="/WEB-INF/jsp/order-table-filter.jsp"%>
</c:url>


<%@ include file="/WEB-INF/jsp/header.jsp" %>

<c:set var="currentId" value="${not empty order.id ? order.id : param.id}" />


<c:choose>
    <c:when test="${not empty currentId}">
        <c:set var="pageTitle" value="Изменение заказа" />
        <c:set var="formAction" value="change" />
        <c:set var="buttonText" value="Изменить" />
    </c:when>
    <c:otherwise>
        <c:set var="pageTitle" value="Создание заказа" />
        <c:set var="formAction" value="create" />
        <c:set var="buttonText" value="Создать" />
    </c:otherwise>
</c:choose>


<%@ include file="/WEB-INF/jsp/validation-error.jsp"%>


<h1>${pageTitle}</h1>
<form action="${contextPath}/orders" method="post">

    <c:if test="${not empty currentId}">
        <input type="hidden" name="id" value="${currentId}">
    </c:if>

    <input type="hidden" name="action" value="${formAction}">
    <input type="hidden" name="fCarId" value="${param.fCarId}">
    <input type="hidden" name="fMechanicId" value="${param.fMechanicId}">
    <input type="hidden" name="fStatus" value="${param.fStatus}">

    <label for="description">Описание</label>
    <input type="text" id="description" name="description" value="<c:out value="${empty param.description ? order.description : param.description}"/>">

    <label for="cost">Стоимость</label>
    <input type="text" id="cost" name="cost" value = "<c:out value="${empty param.cost ? order.cost : param.cost}"/>">

    <c:set var="currentCarId" value="${not empty param.carId ? param.carId : order.car.id}"/>

    <c:choose>
        <c:when test="${empty currentId}">
            <select class="carId-select" name="carId">
                <option value="">Выберите автомобиль</option>
                <c:forEach var="car" items="${cars}">
                    <option value="${car.id}" ${car.id == currentCarId ? 'selected' : ''}>
                        <c:out value="${car.brand}"/>
                        <c:out value="${car.model}"/>
                        (<c:out value="${car.licensePlate}"/>)
                    </option>
                </c:forEach>
            </select>
        </c:when>
        <c:otherwise>
            <c:forEach var="car" items="${cars}">
                <c:if test="${currentCarId == car.id}">
                    <label for="car">Автомобиль</label>
                    <input type="text" id="car" value="<c:out value='${car.brand}'/> <c:out value='${car.model}'/> (<c:out value='${car.licensePlate}'/>)" readonly>
                    <input type="hidden" name="carId" value="${currentCarId}">
                </c:if>
            </c:forEach>
        </c:otherwise>
    </c:choose>


    <c:set var="currentMechanicId" value="${not empty param.mechanicId ? param.mechanicId : order.mechanic.id}"/>
    <select class="mechanicId-select" name="mechanicId">
        <option value="">Выберите механика</option>
        <c:forEach var="mechanic" items="${mechanics}">
            <option value="${mechanic.id}" ${mechanic.id == currentMechanicId ? 'selected' : ''}>
                <c:out value="${mechanic.name}"/>
            </option>
        </c:forEach>
    </select>

    <c:set var="currentStatus" value="${not empty param.status ? param.status : order.status}"/>
    <select class="mechanicId-select" name="status">
        <option value="">Выберите статус</option>
        <c:forEach var="status" items="${statuses}">
            <option value="${status.name()}" ${status.name() == currentStatus ? 'selected' : ''}>
                <c:out value="${status.getRuStatus()}"/>
            </option>
        </c:forEach>
    </select>

    <button type="submit">${buttonText}</button>



    <a href="${backMainUrl}">Отмена</a>


</form>

</body>


</html>