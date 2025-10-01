<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="bebe._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <section class="row" aria-labelledby="aspnetTitle">
            <h1 id="">Kustuta film</h1>
            <p>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" DataKeyNames="piletID" DataSourceID="SqlDataSource1_piletdel" ForeColor="Black" GridLines="Vertical">
                    <AlternatingRowStyle BackColor="#CCCCCC" />
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" DeleteText="Kustuta" />
                        <asp:BoundField DataField="filmiNimi" HeaderText="filmiNimi" SortExpression="filmiNimi" />
                        <asp:BoundField DataField="hind" HeaderText="hind" SortExpression="hind" />
                        <asp:BoundField DataField="filmizanrID" HeaderText="filmizanrID" SortExpression="filmizanrID" />
                    </Columns>
                    <FooterStyle BackColor="#CCCCCC" />
                    <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#808080" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#383838" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1_piletdel" runat="server" ConflictDetection="CompareAllValues" ConnectionString="<%$ ConnectionStrings:kinoConnectionString %>" DeleteCommand="DELETE FROM [piletiMüük] WHERE [piletID] = @original_piletID AND (([filmiNimi] = @original_filmiNimi) OR ([filmiNimi] IS NULL AND @original_filmiNimi IS NULL)) AND (([ostukuupäev] = @original_ostukuupäev) OR ([ostukuupäev] IS NULL AND @original_ostukuupäev IS NULL)) AND (([hind] = @original_hind) OR ([hind] IS NULL AND @original_hind IS NULL)) AND (([filmizanrID] = @original_filmizanrID) OR ([filmizanrID] IS NULL AND @original_filmizanrID IS NULL))" InsertCommand="INSERT INTO [piletiMüük] ([filmiNimi], [ostukuupäev], [hind], [filmizanrID]) VALUES (@filmiNimi, @ostukuupäev, @hind, @filmizanrID)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [piletiMüük]" UpdateCommand="UPDATE [piletiMüük] SET [filmiNimi] = @filmiNimi, [ostukuupäev] = @ostukuupäev, [hind] = @hind, [filmizanrID] = @filmizanrID WHERE [piletID] = @original_piletID AND (([filmiNimi] = @original_filmiNimi) OR ([filmiNimi] IS NULL AND @original_filmiNimi IS NULL)) AND (([ostukuupäev] = @original_ostukuupäev) OR ([ostukuupäev] IS NULL AND @original_ostukuupäev IS NULL)) AND (([hind] = @original_hind) OR ([hind] IS NULL AND @original_hind IS NULL)) AND (([filmizanrID] = @original_filmizanrID) OR ([filmizanrID] IS NULL AND @original_filmizanrID IS NULL))">
                    <DeleteParameters>
                        <asp:Parameter Name="original_piletID" Type="Int32" />
                        <asp:Parameter Name="original_filmiNimi" Type="String" />
                        <asp:Parameter Name="original_ostukuupäev" Type="DateTime" />
                        <asp:Parameter Name="original_hind" Type="Decimal" />
                        <asp:Parameter Name="original_filmizanrID" Type="Int32" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="filmiNimi" Type="String" />
                        <asp:Parameter Name="ostukuupäev" Type="DateTime" />
                        <asp:Parameter Name="hind" Type="Decimal" />
                        <asp:Parameter Name="filmizanrID" Type="Int32" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="filmiNimi" Type="String" />
                        <asp:Parameter Name="ostukuupäev" Type="DateTime" />
                        <asp:Parameter Name="hind" Type="Decimal" />
                        <asp:Parameter Name="filmizanrID" Type="Int32" />
                        <asp:Parameter Name="original_piletID" Type="Int32" />
                        <asp:Parameter Name="original_filmiNimi" Type="String" />
                        <asp:Parameter Name="original_ostukuupäev" Type="DateTime" />
                        <asp:Parameter Name="original_hind" Type="Decimal" />
                        <asp:Parameter Name="original_filmizanrID" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </p>
            <p>
                <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" BackColor="#CCCCCC" BorderColor="#999999" BorderStyle="Solid" BorderWidth="3px" CellPadding="4" CellSpacing="2" DataKeyNames="filmizanrID" DataSourceID="SqlDataSource1_zanrdel" ForeColor="Black">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" />
                        <asp:BoundField DataField="filmizanrID" HeaderText="filmizanrID" InsertVisible="False" ReadOnly="True" SortExpression="filmizanrID" />
                        <asp:BoundField DataField="filmizanr" HeaderText="filmizanr" SortExpression="filmizanr" ShowHeader="False" />
                    </Columns>
                    <FooterStyle BackColor="#CCCCCC" />
                    <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#CCCCCC" ForeColor="Black" HorizontalAlign="Left" />
                    <RowStyle BackColor="White" />
                    <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#808080" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#383838" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1_zanrdel" runat="server" ConnectionString="<%$ ConnectionStrings:kinoConnectionString %>" DeleteCommand="DELETE FROM [filmiZanr] WHERE [filmizanrID] = @filmizanrID" InsertCommand="INSERT INTO [filmiZanr] ([filmizanr]) VALUES (@filmizanr)" SelectCommand="SELECT * FROM [filmiZanr]" UpdateCommand="UPDATE [filmiZanr] SET [filmizanr] = @filmizanr WHERE [filmizanrID] = @filmizanrID">
                    <DeleteParameters>
                        <asp:Parameter Name="filmizanrID" Type="Int32" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="filmizanr" Type="String" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="filmizanr" Type="String" />
                        <asp:Parameter Name="filmizanrID" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </p>
        </section>
    </main>

</asp:Content>
