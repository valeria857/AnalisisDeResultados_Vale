<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Produc.aspx.cs" Inherits="AnalisisDeResultados_Vale.Produc" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 391px;
        }
    </style>
</head>
<body>
    <center>
    <form id="form1" runat="server">
        <div>
            <center>
                <h1>Tabla Producto</h1>
            </center>
        </div>
    <table class="auto-style1">
        <tr>
            <td class="auto-style2">ID Producto</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            &nbsp;
                <asp:Button ID="Button7" runat="server" OnClick="Button7_Click" Text="Search" />
                <br />
                <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">ID Categoria</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">ID Proveedora</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Producto</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Descripción</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Imangén</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Precio</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Número en Stock</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox8" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Numero en Orden </td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox9" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">Nivel de Reorden</td>
            <td>:</td>
            <td>
                <asp:TextBox ID="TextBox10" runat="server"></asp:TextBox>
            </td>
        </tr>
    </table>
   
    <p>
        &nbsp;</p>
    <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" style="font-size: x-large" Text="New" />
    &nbsp;
    <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" style="font-size: x-large" Text="Save" />
    &nbsp;
    <asp:Button ID="Button4" runat="server" OnClick="Button4_Click" style="font-size: x-large" Text="Update" />
    &nbsp;
    <asp:Button ID="Button5" runat="server" OnClick="Button5_Click" style="font-size: x-large" Text="Delete" />
    &nbsp;
    <asp:Button ID="Button6" runat="server" OnClick="Button6_Click" style="font-size: x-large" Text="Show" />
        <br />
        <br />
        <asp:GridView ID="GridView1" runat="server" Width="771px">
        </asp:GridView>
 </form>
</center>
</body>
</html>
