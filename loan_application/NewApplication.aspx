<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="NewApplication.aspx.cs"
    Inherits="NewApplication" %>

<!DOCTYPE html>
<html>
<head>
    <title>New Loan Application</title>
</head>

<body>
<form runat="server">

<div style="border:1px solid black; width:850px; margin:auto">

    <!-- Header -->
    <div style="text-align:center; font-size:22px; font-weight:bold; padding:10px">
        HDFC Loans - Next Step to Dream
    </div>

    <!-- Logged in -->
    <div style="padding:5px">
        Logged In:
        <asp:Label ID="lblUser" runat="server"></asp:Label>

        <asp:Button ID="btnLogout" runat="server"
            Text="Logout" Style="float:right"
            OnClick="btnLogout_Click" />
    </div>

    <hr />

    <!-- Menu -->
    <div style="padding:5px">
        <a href="Home.aspx">Home</a> |
        <a href="NewApplication.aspx">New Application</a> |
        <a href="UpdateApplication.aspx">Update Application</a> |
        <a href="RemoveApplication.aspx">Remove Application</a> |
        <a href="ViewApplications.aspx">View All</a>
    </div>

    <hr />

    <!-- Form -->
    <h3 align="center">NEW LOAN APPLICATION</h3>

    <table align="center" cellpadding="5">

        <tr>
            <td>Saving Account No :</td>
            <td>
                <asp:TextBox ID="txtAccNo" runat="server" OnTextChanged="txtAccNo_TextChanged" />
                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtAccNo"
                    ErrorMessage="Account No is required"
                    ForeColor="Red" />
            </td>
        </tr>

        <tr>
            <td>Account Holder Name :</td>
            <td>
                <asp:TextBox ID="txtName" runat="server" />
                <asp:RequiredFieldValidator runat="server"
                    ControlToValidate="txtName"
                    ErrorMessage="Name is required"
                    ForeColor="Red" />
