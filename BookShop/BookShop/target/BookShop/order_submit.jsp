<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>支付</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <link type="text/css" rel="stylesheet" href="css/bootstrap.css">
    <link type="text/css" rel="stylesheet" href="css/style.css">
    <script type="text/javascript" src="js/jquery.min.js"></script>
    <script type="text/javascript" src="js/bootstrap.min.js"></script>
    <script type="text/javascript" src="layer/layer.js"></script>
    <script type="text/javascript" src="js/cart.js"></script>
</head>
<body>







<!--header-->
<jsp:include page="header.jsp"></jsp:include>
<!--//header-->

<div class="cart-items">
    <div class="container">
        <h2 style="font-size: 20px">确认收货信息</h2>
        <form class="form-horizontal" action="order_confirm.action" method="post" id="payform">
            <div class="row">
                <label class="control-label col-md-1">收货人</label>
                <div class="col-md-6">
                    <input type="text" class="form-control" name="name" value="${user.urealname }" style="height:auto;padding:10px;" readonly="readonly" required="required"><br>
                </div>
            </div>
            <div class="row">
                <label class="control-label col-md-1">收货电话</label>
                <div class="col-md-6">
                    <input type="text" class="form-control" name="phone" value="${user.uphone }" style="height:auto;padding:10px;" readonly="readonly" required="required"><br>
                </div>
            </div>
            <div class="row">
                <label class="control-label col-md-1">收货地址</label>
                <div class="col-md-6">
                    <input type="text" class="form-control" name="address" value="${user.uaddress }" style="height:auto;padding:10px;" readonly="readonly" required="required"><br>
                </div>
            </div>

            <br><hr><br>

            <h2 style="font-size: 20px">确认订单信息</h2>
            <h3 style="font-size: 20px">商品数量: ${order.oamount }</h3>
            <h3 style="font-size: 20px">支付金额:<strong style="color: red"> ¥${order.ototal }</strong></h3><br><br>

            <div class="register-but text-center">
                <input type="submit" value="生成订单">
                <div class="clearfix"> </div>
            </div>
        </form>
    </div>
</div>





<!--footer-->
<jsp:include page="footer.jsp"></jsp:include>
<!--//footer-->


<script type="text/javascript">
    function dopay(paytype){
        $("#paytype").val(paytype);
        $("#payform").submit();
    }
</script>

</body>
</html>
