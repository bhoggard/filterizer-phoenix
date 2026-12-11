defmodule FilterizerWeb.Admin.NeighborhoodLiveTest do
  use FilterizerWeb.ConnCase

  import Phoenix.LiveViewTest
  import Filterizer.ListingsFixtures

  @create_attrs %{name: "some name"}
  @update_attrs %{name: "some updated name"}
  @invalid_attrs %{name: nil}
  defp create_neighborhood(_) do
    neighborhood = neighborhood_fixture()

    %{neighborhood: neighborhood}
  end

  describe "Index" do
    setup [:create_neighborhood]

    test "lists all neighborhoods", %{conn: conn, neighborhood: neighborhood} do
      {:ok, _index_live, html} = live(conn, ~p"/admin/neighborhoods")

      assert html =~ "Listing Neighborhoods"
      assert html =~ neighborhood.name
    end

    test "saves new neighborhood", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/admin/neighborhoods")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Neighborhood")
               |> render_click()
               |> follow_redirect(conn, ~p"/admin/neighborhoods/new")

      assert render(form_live) =~ "New Neighborhood"

      assert form_live
             |> form("#neighborhood-form", neighborhood: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#neighborhood-form", neighborhood: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/admin/neighborhoods")

      html = render(index_live)
      assert html =~ "Neighborhood created successfully"
      assert html =~ "some name"
    end

    test "updates neighborhood in listing", %{conn: conn, neighborhood: neighborhood} do
      {:ok, index_live, _html} = live(conn, ~p"/admin/neighborhoods")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#neighborhoods-#{neighborhood.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/admin/neighborhoods/#{neighborhood}/edit")

      assert render(form_live) =~ "Edit Neighborhood"

      assert form_live
             |> form("#neighborhood-form", neighborhood: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#neighborhood-form", neighborhood: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/admin/neighborhoods")

      html = render(index_live)
      assert html =~ "Neighborhood updated successfully"
      assert html =~ "some updated name"
    end

    test "deletes neighborhood in listing", %{conn: conn, neighborhood: neighborhood} do
      {:ok, index_live, _html} = live(conn, ~p"/admin/neighborhoods")

      assert index_live
             |> element("#neighborhoods-#{neighborhood.id} a", "Delete")
             |> render_click()

      refute has_element?(index_live, "#neighborhoods-#{neighborhood.id}")
    end
  end

  describe "Show" do
    setup [:create_neighborhood]

    test "displays neighborhood", %{conn: conn, neighborhood: neighborhood} do
      {:ok, _show_live, html} = live(conn, ~p"/admin/neighborhoods/#{neighborhood}")

      assert html =~ "Show Neighborhood"
      assert html =~ neighborhood.name
    end

    test "updates neighborhood and returns to show", %{conn: conn, neighborhood: neighborhood} do
      {:ok, show_live, _html} = live(conn, ~p"/admin/neighborhoods/#{neighborhood}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(
                 conn,
                 ~p"/admin/neighborhoods/#{neighborhood}/edit?return_to=show"
               )

      assert render(form_live) =~ "Edit Neighborhood"

      assert form_live
             |> form("#neighborhood-form", neighborhood: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#neighborhood-form", neighborhood: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/admin/neighborhoods/#{neighborhood}")

      html = render(show_live)
      assert html =~ "Neighborhood updated successfully"
      assert html =~ "some updated name"
    end
  end
end
