<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>我的订单</title>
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
<jsp:include page="header.jsp">
    <jsp:param name="flag" value="5"></jsp:param>
</jsp:include>
<!--//header-->
<!--cart-items-->
<div class="cart-items">
    <div class="container">
        <h2>我的订单</h2>

        <c:if test="${!empty msg }">
            <div class="alert alert-success">${msg }</div>
        </c:if>
        <c:if test="${!empty failmsg }">
            <div class="alert alert-danger">${failmsg }</div>
        </c:if>

        <table class="table table-bordered table-hover">
            <tr>
                <th width="10%">ID</th>
                <th width="10%">总价</th>
                <th width="20%">商品详情</th>
                <th width="25%">收货信息</th>
                <th width="10%">订单状态</th>
                <th width="8%">支付方式</th>
                <th width="10%">下单时间</th>
                <th width="7%">操作</th>
            </tr>
            <c:forEach items="${orderList }" var="order">
                <tr>
                    <td><p>${order.oid }</p></td>
                    <td><p>¥${order.ototal }</p></td>
                    <td>
                        <c:forEach items="${order.itemList }" var="item">
                            <p>${item.book.bname } (¥${item.oiprice }) x ${item.oiamount }</p>
                        </c:forEach>
                    </td>
                    <td>
                        <p><strong>${order.orealname }</strong></p>
                        <p>${order.ophone }</p>
                        <p>${order.oaddress }</p>
                    </td>
                    <td>
                        <p>
                            <c:if test="${order.ostatus==1 }"><span style="color:orange;">待支付</span></c:if>
                            <c:if test="${order.ostatus==2 }"><span style="color:red;">已付款</span></c:if>
                            <c:if test="${order.ostatus==3 }"><span style="color:green;">已发货</span></c:if>
                            <c:if test="${order.ostatus==4 }"><span style="color:black;">已完成</span></c:if>
                        </p>
                    </td>
                    <td>
                        <p>
                            <c:if test="${order.opaytype==0 }">未选择</c:if>
                            <c:if test="${order.opaytype==1 }">微信</c:if>
                            <c:if test="${order.opaytype==2 }">支付宝</c:if>
                            <c:if test="${order.opaytype==3 }">货到付款</c:if>
                        </p>
                    </td>
                    <td><p>${order.odatetime }</p></td>
                    <td>
                        <c:if test="${order.ostatus==1 }">
                            <button class="btn btn-primary btn-sm" onclick="showPayModal('${order.oid}')">支付</button><br>
                            <button class="btn btn-danger btn-sm" onclick="cancelOrder('${order.oid}')">取消</button>
                        </c:if>
                        <c:if test="${order.ostatus==2 }">
                            <button class="btn btn-warning btn-sm" onclick="showEditAddressModal('${order.oid}','${order.orealname}','${order.ophone}','${order.oaddress}')">修改地址</button>
                        </c:if>
                        <c:if test="${order.ostatus==3 }">
                            <button class="btn btn-info btn-sm" onclick="trackOrder('${order.oid}')">追踪订单</button>
                        </c:if>
                        <c:if test="${order.ostatus==4 }">
                            <c:if test="${empty order.ocomment }">
                                <button class="btn btn-success btn-sm" onclick="showCommentModal('${order.oid}')">评价</button><br>
                            </c:if>
                            <button class="btn btn-danger btn-sm" onclick="deleteCompletedOrder('${order.oid}')">删除</button>
                        </c:if>
                    </td>
                </tr>
                <c:if test="${!empty order.ocomment }">
                    <tr>
                        <td colspan="8" style="background-color:#f9f9f9;">
                            <strong>用户评价：</strong>
                            <c:forEach begin="1" end="${order.orating }" step="1">⭐</c:forEach>
                            <p style="margin-top:5px;">${order.ocomment }</p>
                        </td>
                    </tr>
                </c:if>
            </c:forEach>
        </table>
    </div>
</div>
<!--//cart-items-->
<!--footer-->
<jsp:include page="footer.jsp"></jsp:include>
<!--//footer-->

<script type="text/javascript">
    function showPayModal(oid) {
        var html = '<div style="padding:20px;">' +
            '<h4>选择支付方式</h4>' +
            '<div style="margin-top:20px;">' +
            '<label><input type="radio" name="paytype" value="1" checked> 微信支付</label><br><br>' +
            '<label><input type="radio" name="paytype" value="2"> 支付宝</label><br><br>' +
            '<label><input type="radio" name="paytype" value="3"> 货到付款</label>' +
            '</div>' +
            '</div>';

        layer.open({
            type: 1,
            title: '支付订单',
            area: ['400px', '300px'],
            content: html,
            btn: ['确认支付', '取消'],
            yes: function(index){
                var paytype = $('input[name="paytype"]:checked').val();
                var form = $('<form action="order_pay.action" method="post"></form>');
                form.append('<input type="hidden" name="oid" value="' + oid + '">');
                form.append('<input type="hidden" name="opaytype" value="' + paytype + '">');
                $('body').append(form);
                form.submit();
            }
        });
    }

    function cancelOrder(oid) {
        layer.confirm('确定要取消这个订单吗？', {
            btn: ['确定', '取消']
        }, function(){
            var form = $('<form action="order_cancel.action" method="post"></form>');
            form.append('<input type="hidden" name="oid" value="' + oid + '">');
            $('body').append(form);
            form.submit();
        });
    }

    function showEditAddressModal(oid, name, phone, address) {
        var html = '<div style="padding:20px;">' +
            '<h4>修改收货信息</h4>' +
            '<div style="margin-top:20px;">' +
            '<div class="form-group"><label>收货人：</label><input type="text" id="edit_name" class="form-control" value="' + name + '"></div>' +
            '<div class="form-group"><label>联系电话：</label><input type="text" id="edit_phone" class="form-control" value="' + phone + '"></div>' +
            '<div class="form-group"><label>收货地址：</label><input type="text" id="edit_address" class="form-control" value="' + address + '"></div>' +
            '</div>' +
            '</div>';

        layer.open({
            type: 1,
            title: '修改收货信息',
            area: ['500px', '400px'],
            content: html,
            btn: ['确认修改', '取消'],
            yes: function(index){
                var newName = $('#edit_name').val();
                var newPhone = $('#edit_phone').val();
                var newAddress = $('#edit_address').val();
                var form = $('<form action="order_update_address.action" method="post"></form>');
                form.append('<input type="hidden" name="oid" value="' + oid + '">');
                form.append('<input type="hidden" name="orealname" value="' + newName + '">');
                form.append('<input type="hidden" name="ophone" value="' + newPhone + '">');
                form.append('<input type="hidden" name="oaddress" value="' + newAddress + '">');
                $('body').append(form);
                form.submit();
            }
        });
    }

    function trackOrder(oid) {
        window.location.href = 'order_track.action?oid=' + oid;
    }

    function showCommentModal(oid) {
        var html = '<div style="padding:20px;">' +
            '<h4>订单评价</h4>' +
            '<div style="margin-top:20px;">' +
            '<div class="form-group"><label>评分：</label>' +
            '<select id="rating" class="form-control">' +
            '<option value="5">⭐⭐⭐⭐⭐ 非常满意</option>' +
            '<option value="4">⭐⭐⭐⭐ 满意</option>' +
            '<option value="3">⭐⭐⭐ 一般</option>' +
            '<option value="2">⭐⭐ 不满意</option>' +
            '<option value="1">⭐ 非常不满意</option>' +
            '</select></div>' +
            '<div class="form-group"><label>评价内容：</label>' +
            '<textarea id="comment" class="form-control" rows="5" placeholder="请输入您的评价..."></textarea></div>' +
            '</div>' +
            '</div>';

        layer.open({
            type: 1,
            title: '评价订单',
            area: ['500px', '450px'],
            content: html,
            btn: ['提交评价', '取消'],
            yes: function(index){
                var rating = $('#rating').val();
                var comment = $('#comment').val();
                if(comment.trim() === '') {
                    layer.msg('请输入评价内容');
                    return;
                }
                var form = $('<form action="order_comment.action" method="post"></form>');
                form.append('<input type="hidden" name="oid" value="' + oid + '">');
                form.append('<input type="hidden" name="ocomment" value="' + comment + '">');
                form.append('<input type="hidden" name="orating" value="' + rating + '">');
                $('body').append(form);
                form.submit();
            }
        });
    }

    function deleteCompletedOrder(oid) {
        layer.confirm('确定要删除这个订单吗？', {
            btn: ['确定', '取消']
        }, function(){
            var form = $('<form action="order_delete_completed.action" method="post"></form>');
            form.append('<input type="hidden" name="oid" value="' + oid + '">');
            $('body').append(form);
            form.submit();
        });
    }
</script>

</body>
</html>
