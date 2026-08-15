<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>订单追踪</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <link type="text/css" rel="stylesheet" href="css/bootstrap.css">
    <link type="text/css" rel="stylesheet" href="css/style.css">
    <script type="text/javascript" src="js/jquery.min.js"></script>
    <script type="text/javascript" src="js/bootstrap.min.js"></script>
    <script type="text/javascript" src="layer/layer.js"></script>
    <style>
        .track-container {
            padding: 30px;
            max-width: 800px;
            margin: 0 auto;
        }
        .track-header {
            background: #f5f5f5;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 30px;
        }
        .track-timeline {
            position: relative;
            padding-left: 30px;
        }
        .track-timeline::before {
            content: '';
            position: absolute;
            left: 10px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: #ddd;
        }
        .track-item {
            position: relative;
            margin-bottom: 30px;
            padding: 15px;
            background: #fff;
            border: 1px solid #e0e0e0;
            border-radius: 5px;
        }
        .track-item::before {
            content: '';
            position: absolute;
            left: -25px;
            top: 20px;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #5cb85c;
            border: 2px solid #fff;
        }
        .track-item.inactive::before {
            background: #ddd;
        }
        .track-item .time {
            color: #999;
            font-size: 12px;
            margin-bottom: 5px;
        }
        .track-item .status {
            font-size: 16px;
            font-weight: bold;
            color: #333;
        }
        .track-item .description {
            color: #666;
            margin-top: 5px;
        }
        .track-item.active {
            border-color: #5cb85c;
            background: #f9fff9;
        }
    </style>
</head>
<body>
<!--header-->
<jsp:include page="header.jsp">
    <jsp:param name="flag" value="5"></jsp:param>
</jsp:include>
<!--//header-->

<div class="track-container">
    <h2 style="margin-bottom: 30px;">订单追踪</h2>

    <div class="track-header">
        <h4>订单编号：${trackOrder.oid }</h4>
        <p>下单时间：${trackOrder.odatetime }</p>
        <p>订单金额：¥${trackOrder.ototal }</p>
        <p>收货人：${trackOrder.orealname } ${trackOrder.ophone }</p>
        <p>收货地址：${trackOrder.oaddress }</p>
    </div>

    <h4 style="margin-bottom: 20px;">物流信息</h4>
    <div class="track-timeline">
        <div class="track-item ${trackOrder.ostatus >= 4 ? 'active' : 'inactive'}">
            <div class="time">${trackOrder.odatetime }</div>
            <div class="status">订单已完成</div>
            <div class="description">您的订单已送达，感谢您的购买！</div>
        </div>

        <div class="track-item ${trackOrder.ostatus >= 3 ? 'active' : 'inactive'}">
            <div class="time">${trackOrder.odatetime }</div>
            <div class="status">商品已发货</div>
            <div class="description">商家已发货，商品正在运输中</div>
        </div>

        <div class="track-item ${trackOrder.ostatus >= 2 ? 'active' : 'inactive'}">
            <div class="time">${trackOrder.odatetime }</div>
            <div class="status">已付款</div>
            <div class="description">
                <c:if test="${trackOrder.opaytype==1 }">微信支付成功</c:if>
                <c:if test="${trackOrder.opaytype==2 }">支付宝支付成功</c:if>
                <c:if test="${trackOrder.opaytype==3 }">选择货到付款</c:if>
            </div>
        </div>

        <div class="track-item ${trackOrder.ostatus >= 1 ? 'active' : 'inactive'}">
            <div class="time">${trackOrder.odatetime }</div>
            <div class="status">订单生成</div>
            <div class="description">您的订单已生成，等待付款</div>
        </div>
    </div>

    <div style="margin-top: 30px; text-align: center;">
        <a href="order_list.action" class="btn btn-primary">返回订单列表</a>
    </div>
</div>

<!--footer-->
<jsp:include page="footer.jsp"></jsp:include>
<!--//footer-->

</body>
</html>
