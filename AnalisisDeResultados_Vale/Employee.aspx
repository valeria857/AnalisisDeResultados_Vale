<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="AnalisisDeResultados_Vale.Employee" %>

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
            height: 26px;
        }
        .auto-style3 {
            font-size: x-large;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <center>
                <h1>Tabla Empleado</h1>
                <table class="auto-style1">
                    <tr>
                        <td class="auto-style2">ID Empleado</td>
                        <td class="auto-style2">:</td>
                        <td class="auto-style2">
                            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
&nbsp;
                            <asp:Button ID="Button7" runat="server" OnClick="Button7_Click" Text="Search" />
                            <br />
                            <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>Apellido</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Nombre</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Inicial del segundo nombre</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Dirección</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Ciudad</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Estado donde vive</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Código postal</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox8" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Télefono</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox9" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Correo Electrónico</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox10" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Contraseña</td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="TextBox11" runat="server"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>Estado</td>
                        <td>:</td>
                        <td>
                            <asp:RadioButtonList ID="RadioButtonList1" runat="server">
                                <asp:ListItem>Activo</asp:ListItem>
                                <asp:ListItem>Inactivo</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                    </tr>
                </table>
                <p>
    <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" style="font-size: x-large" Text="New" />
    &nbsp;
    <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" style="font-size: x-large" Text="Save" />
    &nbsp;
    <asp:Button ID="Button8" runat="server" CssClass="auto-style3" OnClick="Button8_Click" Text="Update" />
    &nbsp;
    <asp:Button ID="Button5" runat="server" OnClick="Button5_Click" style="font-size: x-large" Text="Delete" />
    &nbsp;
    <asp:Button ID="Button6" runat="server" OnClick="Button6_Click" style="font-size: x-large" Text="Show" />
                </p>
                <p>
                    <asp:GridView ID="GridView1" runat="server" Width="771px">
                    </asp:GridView>
                </p>
                <p>&nbsp;</p>
            </center>
        </div>
    </form>
</body>
</html>
