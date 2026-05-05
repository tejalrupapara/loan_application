<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>



<!DOCTYPE html>
<html>
<head>
    <title>HDFC Loans</title>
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

        <asp:Button ID="btnLogout" runat="server" Text="Logout"
            Style="float:right" OnClick="btnLogout_Click" />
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

    <!-- Content -->
    <p>
        Welcome to the place to fulfill your dreams for the family and social needs.
    </p>

    <hr />

    <!-- Footer -->
    <div style="padding:10px">
        <b>Contact Us:</b><br />
        HDFC Loans Systems,<br />
        Mumbai, Maharashtra, India
    </div>

</div>

</form>
</body>
</html>
