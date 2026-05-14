<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura2018.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <<style>
    /* Fondo con combinación de dos colores (Azul oscuro a Gris azulado) */
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center; /* Centra horizontalmente */
        align-items: center;     /* Centra verticalmente */
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
        font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
    }

    /* Contenedor blanco para que resalten los controles */
    .main-container {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        width: 100%;
        max-width: 400px;
        text-align: left;
    }

    /* Estilo para las etiquetas */
    label, span[id*="Label"] {
        display: block;
        color: #333;
        font-weight: 600;
        margin-bottom: 8px;
        margin-top: 15px;
        font-size: 0.9rem;
    }

    /* Estilo para el DropDownList y ListBox */
    select {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 6px;
        background-color: #f9f9f9;
        font-size: 1rem;
        color: #444;
        transition: all 0.3s ease;
    }

    /* Efecto al seleccionar los campos */
    select:focus {
        outline: none;
        border-color: #2a5298;
        box-shadow: 0 0 0 3px rgba(42, 82, 152, 0.1);
    }

    /* Ajuste para el ListBox */
    select[size] {
        height: 180px; /* Ajuste para mostrar los 7 renglones */
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:SqlDataSource runat="server" ID="sdsDropDownListCategory" 
    ConnectionString="<%$ConnectionStrings:SportsPlay%>" 
    SelectCommand="SELECT CategoryID, Category 
                   FROM Category 
                   ORDER BY Category;">
</asp:SqlDataSource>

<asp:SqlDataSource runat="server" ID="sdsListBoxProduct" 
    ConnectionString="<%$ConnectionStrings:SportsPlay%>" 
    SelectCommand="SELECT ProductID, Product 
                   FROM Product 
                   WHERE CategoryID = @CategoryID 
                   ORDER BY Product;">
    <SelectParameters>
        <asp:ControlParameter ControlID="ddlCategory" Direction="Input" 
            Name="CategoryID" PropertyName="SelectedValue" 
            Type="Int32" />
    </SelectParameters>
</asp:SqlDataSource>

<div class="main-container">
    <asp:Label runat="server" Text="Category" /><br />
    <asp:DropDownList runat="server" ID="ddlCategory" AutoPostBack="true" 
        DataSourceID="sdsDropDownListCategory" DataTextField="Category" 
        DataValueField="CategoryID" /><br />

    <asp:Label runat="server" Text="Product" /><br />
    <asp:ListBox runat="server" ID="libProduct" 
        DataSourceID="sdsListBoxProduct" DataTextField="Product" 
        DataValueField="ProductID" Rows="7" />
</div>
    </form>
</body>
</html>
