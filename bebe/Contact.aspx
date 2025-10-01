<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="bebe.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h1 id="title"><%: Title %>Piletite ja filmizanride läbivaatus</h1>
        <p>
            <asp:GridView ID="GridView4" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="piletID" DataSourceID="SqlDataSource1be1" ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                <Columns>
                    <asp:BoundField DataField="piletID" HeaderText="piletID" InsertVisible="False" ReadOnly="True" SortExpression="piletID" />
                    <asp:BoundField DataField="filmiNimi" HeaderText="filmiNimi" SortExpression="filmiNimi" />
                    <asp:BoundField DataField="ostukuupäev" HeaderText="ostukuupäev" SortExpression="ostukuupäev" />
                    <asp:BoundField DataField="hind" HeaderText="hind" SortExpression="hind" />
                    <asp:BoundField DataField="filmizanr" HeaderText="filmizanr" SortExpression="filmizanr" />
                </Columns>
                <EditRowStyle BackColor="#999999" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#E9E7E2" />
                <SortedAscendingHeaderStyle BackColor="#506C8C" />
                <SortedDescendingCellStyle BackColor="#FFFDF8" />
                <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1be1" runat="server" ConnectionString="<%$ ConnectionStrings:kinoConnectionString %>" SelectCommand="SELECT piletiMüük.*, filmiZanr.filmizanr FROM filmiZanr INNER JOIN piletiMüük ON filmiZanr.filmizanrID = piletiMüük.filmizanrID"></asp:SqlDataSource>
</p>
    <p>
            &nbsp;</p>
    <p>
            &nbsp;</p>
<p>
            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataKeyNames="filmizanrID" DataSourceID="SqlDataSource1_zanrgrid" CellPadding="4" ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:BoundField DataField="filmizanr" HeaderText="filmizanr" SortExpression="filmizanr" />
                    <asp:BoundField DataField="filmizanrID" HeaderText="filmizanrID" InsertVisible="False" SortExpression="filmizanrID" ShowHeader="False" Visible="False" />
                </Columns>
                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1_zanrgrid" runat="server" ConnectionString="<%$ ConnectionStrings:kinoConnectionString %>" SelectCommand="SELECT [filmizanr], [filmizanrID] FROM [filmiZanr]"></asp:SqlDataSource>
</p>
    </main>
</asp:Content>
