<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.vmodel.TestStudent" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: Arial, sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(to right,#35c9e8,#4a8df6);
}

.container{
    width:500px;
    background:#f2f2f2;
    padding:30px;
    border-radius:20px;
    box-shadow:0px 8px 20px rgba(0,0,0,0.2);
    text-align:center;
}

h1{
    color:#1565ff;
    margin-bottom:30px;
    font-size:40px;
    font-weight:bold;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-bottom:30px;
}

table th{
    background:#1565ff;
    color:white;
    padding:12px;
    font-size:22px;
}

table td{
    background:white;
    padding:12px;
    font-size:20px;
    border:1px solid #ddd;
}

.back-btn{
    display:block;
    width:100%;
    padding:15px;
    background:#1565ff;
    color:white;
    text-decoration:none;
    font-size:22px;
    border-radius:12px;
    transition:0.3s;
}

.back-btn:hover{
    background:#0d47d9;
}

.no-data{
    color:red;
    font-size:24px;
    margin-bottom:20px;
}

</style>

</head>

<body>

<div class="container">

<h1>Student Details</h1>

<%
    TestStudent s = (TestStudent) request.getAttribute("data");

    if(s != null){
%>

<table>

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Marks</th>
</tr>

<tr>
    <td><%= s.getSno() %></td>
    <td><%= s.getSname() %></td>
    <td><%= s.getSmarks() %></td>
</tr>

</table>

<%
    } else {
%>

<div class="no-data">
    No Data Found
</div>

<%
    }
%>

<a href="servlet.html" class="back-btn">
    Back
</a>

</div>

</body>
</html>