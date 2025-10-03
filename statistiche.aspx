<%@ Page Language="C#" AutoEventWireup="true" CodeFile="statistiche.aspx.cs" Inherits="statistiche" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">



<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Frontedge</title>
    <link href="css/style_pagina.css" rel="stylesheet" type="text/css" />
    <script src="script/FusionCharts.js" type="text/javascript"></script>

</head>
<body>
    <form id="form2" runat="server">
   <!--#INCLUDE FILE="testa.aspx"-->
<div class="contenuto">
    <div id="navigazione">
    <ul>
        <li>You are in:</li>
        <%if (Session["LIVELLOID"].ToString() == "2" || (Session["LIVELLOID"].ToString()=="1" && Session["NewLIVELLOID"].ToString()=="2"))
        { %>
        <li>
            <a href="ssl/elencoCentri.aspx">
                <span>Center list</span>
            </a>/
        </li>
        <%} %>
        <li>
            <a href="ssl/elencoPazienti.aspx">
                <span>Patient list</span>
            </a>/
        </li>
        
        <li><span>Statistics &hellip;</span></li>
    </ul>
</div>

        <%if (Session["LIVELLOID"].ToString() == "2")
      { %>
        <div style="text-align:right;right:10px;position:absolute;top:5px; font-size:12px">
            <asp:LinkButton ID="LinkButton1" runat="server" OnClick="CreaTabelleTotali"><b>Tabella totali</b></asp:LinkButton><br />
        </div>
    <%} %>
        <div class="titolo"><div class="fontTitolo">Statistics</div></div><br />
   
        <table cellspacing="0" style="width:810px" align="center" cellpadding="0">
            <tr><td style="font-size:16px;color:#0066CC; font-weight:bold">Total enrolled:&nbsp;<asp:Label ID="lblTotale" runat="server" ForeColor="Red" /></td></tr>
            <tr >
                <td style="z-index:0">
                <asp:Repeater ID="Repeater3" runat="server" DataSourceID="SqlCentro">
                        <HeaderTemplate>
                            <table width="100%" cellspacing="1" cellpadding="1" style="background-color: #333333;color:Black; margin-top:10px">
                            <tr>
                                <td align="center" style="background-color: #00CC00; height:22px"><b>Center N°</b></td>
                                <td align="center" style="background-color: #00CC00"><b>City</b></td>
                                <td align="center" style="background-color: #00CC00"><b>Hospital structure</b></td>
                                <td align="center" style="background-color: #00CC00"><b>No. of patients</b></td>
                            </tr>
                        </HeaderTemplate>
                        <ItemTemplate>
                        <tr>
                            <td align="center" class="TD1" style="background-color: #ffffff">
                                <asp:Label ID="IdLocation" runat="server" Text='<%# Eval("NumCentro")%>' />
                            </td>
                            <td align="center" class="TD1" style="background-color: #ffffff">
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("Citta")%>' />
                            </td>
                            <td align="left" class="TD1" style="background-color: #ffffff">
                                <asp:Label ID="Label2" runat="server" style="text-align:left" Text='<%# Eval("Descrizione")%>' />
                            </td>
                            <td align="center" class="TD1" style="background-color: #ffffff">
                                <asp:Label ID="lblTotPaz" runat="server" Text='<%# Eval("totpaz")%>' />
                            </td>
                        </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </td>
            </tr>
        </table><br />
   
     <asp:SqlDataSource ID="SqlCentro" runat="server" ConnectionString="<%$ ConnectionStrings:FrontedgeDataConnectionString %>"
        ProviderName="<%$ ConnectionStrings:FrontedgeDataConnectionString.ProviderName %>" SelectCommand="">
    </asp:SqlDataSource> 
<%if (Session["LIVELLOID"].ToString() == "12")
      { %>
    <asp:GridView ID="grwTotale" AllowPaging="False" runat="server" Visible="true"
        AutoGenerateColumns="false"
        DataSourceID="SqlTotale" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" 
            GridLines="Both" Width="100%" RowStyle-BorderStyle="Solid" PagerStyle-BorderStyle="Solid" HeaderStyle-BorderStyle="Solid">
        <Columns>
            <asp:BoundField DataField="newNumCentro" HeaderText="Numero centro" ReadOnly="True" ItemStyle-HorizontalAlign="Left">
                <ItemStyle HorizontalAlign="Center"></ItemStyle>
            </asp:BoundField>
            <asp:BoundField DataField="Citta" HeaderText="Citta" ItemStyle-HorizontalAlign="Left">
                <ItemStyle HorizontalAlign="Left"></ItemStyle>
            </asp:BoundField>
            <asp:BoundField DataField="Descrizione" HeaderText="Descrizione" ItemStyle-HorizontalAlign="Left">
                <ItemStyle HorizontalAlign="Left"></ItemStyle>
            </asp:BoundField>
            <asp:BoundField DataField="Primario" HeaderText="Primario" ReadOnly="True" ItemStyle-HorizontalAlign="Left">
            </asp:BoundField>
            <asp:BoundField DataField="NumPaz" HeaderText="N° paziente" ReadOnly="True" ItemStyle-HorizontalAlign="Center">
            </asp:BoundField>
            <asp:BoundField DataField="V0" HeaderText="Enrollment date" DataFormatString="{0:dd/MM/yyyy}" ReadOnly="True" ItemStyle-HorizontalAlign="Center">
            </asp:BoundField>
            <asp:BoundField DataField="V1" HeaderText="Index date" DataFormatString="{0:dd/MM/yyyy}" ReadOnly="True" ItemStyle-HorizontalAlign="Center">
            </asp:BoundField>
        </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlTotale" runat="server" ConnectionString="<%$ ConnectionStrings:FrontedgeDataConnectionString %>"
            ProviderName="<%$ ConnectionStrings:FrontedgeDataConnectionString.ProviderName %>" SelectCommand=""
            >
        </asp:SqlDataSource> 

        <asp:GridView ID="grwAE" AllowPaging="False" runat="server" Visible="true"
            AutoGenerateColumns="false"
            DataSourceID="SqlAE" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" 
            GridLines="Both" Width="100%" RowStyle-BorderStyle="Solid" PagerStyle-BorderStyle="Solid" HeaderStyle-BorderStyle="Solid">
            <Columns>
                <asp:BoundField DataField="newNumCentro" HeaderText="Numero centro" ReadOnly="True" ItemStyle-HorizontalAlign="Left">
                    <ItemStyle HorizontalAlign="Center"></ItemStyle>
                </asp:BoundField>
                <asp:BoundField DataField="Citta" HeaderText="Citta" ItemStyle-HorizontalAlign="Left">
                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                </asp:BoundField>
                <asp:BoundField DataField="Descrizione" HeaderText="Descrizione" ItemStyle-HorizontalAlign="Left">
                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                </asp:BoundField>
                <asp:BoundField DataField="Primario" HeaderText="Primario" ReadOnly="True" ItemStyle-HorizontalAlign="Left">
                </asp:BoundField>
                <asp:BoundField DataField="NumPaz" HeaderText="N° paziente" ReadOnly="True" ItemStyle-HorizontalAlign="Center">
                </asp:BoundField>
                <asp:BoundField DataField="NrEA" HeaderStyle-Font-Bold="true" HeaderText="N° AE" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Top">
                </asp:BoundField>
                <asp:BoundField DataField="newDesc" HeaderStyle-Font-Bold="true" HeaderText="AE Descrizione in eCRF" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top">
                </asp:BoundField> 
                <asp:BoundField DataField="DataInizio" HeaderStyle-Font-Bold="true" HeaderText="Data inizio" DataFormatString="{0:dd/MM/yyyy}" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField>
                <asp:BoundField DataField="DataFine" HeaderStyle-Font-Bold="true" HeaderText="Data fine" DataFormatString="{0:dd/MM/yyyy}" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField>
                <asp:BoundField DataField="Classificazione" HeaderStyle-Font-Bold="true" HeaderText="Classificazione" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField> 
                <asp:BoundField DataField="Intensita" HeaderStyle-Font-Bold="true" HeaderText="Intensità" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField> 
            
                <asp:BoundField DataField="Esito" HeaderStyle-Font-Bold="true" HeaderText="Esito" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField> 
                <asp:BoundField DataField="Trattamento" HeaderStyle-Font-Bold="true" HeaderText="Azioni intraprese" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField> 
                <asp:BoundField DataField="Correlazione" HeaderStyle-Font-Bold="true" HeaderText="Relazione col farmaco" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField> 
                <asp:BoundField DataField="MotivoRelazione" HeaderStyle-Font-Bold="true" HeaderText="Razionale per la correlazione" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField>
                <asp:BoundField DataField="Commenti" HeaderStyle-Font-Bold="true" HeaderText="Commenti inseriti dal centro" ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField>
            
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlAE" runat="server" ConnectionString="<%$ ConnectionStrings:FrontedgeDataConnectionString %>"
            ProviderName="<%$ ConnectionStrings:FrontedgeDataConnectionString.ProviderName %>" SelectCommand=""
            >
        </asp:SqlDataSource> 

        <asp:GridView ID="grwCS" AllowPaging="False" runat="server" Visible="true"
            AutoGenerateColumns="false"
            DataSourceID="SqlCS" BackColor="White" BorderColor="#999999" 
            BorderStyle="None" BorderWidth="1px" CellPadding="3" 
            GridLines="Vertical" Width="750px">
            <Columns>
                <asp:BoundField DataField="newNumCentro" HeaderText="Numero centro" ReadOnly="True" ItemStyle-HorizontalAlign="Left">
                    <ItemStyle HorizontalAlign="Center"></ItemStyle>
                </asp:BoundField>
                <asp:BoundField DataField="Citta" HeaderText="Citta" ItemStyle-HorizontalAlign="Left">
                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                </asp:BoundField>
                <asp:BoundField DataField="Descrizione" HeaderText="Descrizione" ItemStyle-HorizontalAlign="Left">
                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                </asp:BoundField>
                <asp:BoundField DataField="Primario" HeaderText="Primario" ReadOnly="True" ItemStyle-HorizontalAlign="Left">
                </asp:BoundField>
                <asp:BoundField DataField="NumPaz" HeaderText="N° paziente" ReadOnly="True" ItemStyle-HorizontalAlign="Center">
                </asp:BoundField>
                <asp:BoundField DataField="DropOut" HeaderStyle-Font-Bold="true" HeaderText="Drop out SI/NO" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Top">
                </asp:BoundField> 
                <asp:BoundField DataField="DataConclusione" HeaderStyle-Font-Bold="true" HeaderText="Data  conclusione dello studio" DataFormatString="{0:dd/MM/yyyy}" ItemStyle-HorizontalAlign="Center" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField>
                <asp:BoundField DataField="MotivoUscita" HeaderStyle-Font-Bold="true" HeaderText="Studio interrotto per " ItemStyle-HorizontalAlign="Left" ItemStyle-VerticalAlign="Top" >
                </asp:BoundField> 
                
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlCS" runat="server" ConnectionString="<%$ ConnectionStrings:FrontedgeDataConnectionString %>"
            ProviderName="<%$ ConnectionStrings:FrontedgeDataConnectionString.ProviderName %>" SelectCommand=""
            >
        </asp:SqlDataSource> 
    <%} %>
        
</div>

    </form>
</body>
</html>