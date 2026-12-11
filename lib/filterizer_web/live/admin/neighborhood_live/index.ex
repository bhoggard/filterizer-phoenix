defmodule FilterizerWeb.Admin.NeighborhoodLive.Index do
  use FilterizerWeb, :live_view

  alias Filterizer.Listings

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Neighborhoods
        <:actions>
          <.button variant="primary" navigate={~p"/admin/neighborhoods/new"}>
            <.icon name="hero-plus" /> New Neighborhood
          </.button>
        </:actions>
      </.header>

      <.table
        id="neighborhoods"
        rows={@streams.neighborhoods}
        row_click={
          fn {_id, neighborhood} -> JS.navigate(~p"/admin/neighborhoods/#{neighborhood}") end
        }
      >
        <:col :let={{_id, neighborhood}} label="Name">{neighborhood.name}</:col>
        <:action :let={{_id, neighborhood}}>
          <div class="sr-only">
            <.link navigate={~p"/admin/neighborhoods/#{neighborhood}"}>Show</.link>
          </div>
          <.link navigate={~p"/admin/neighborhoods/#{neighborhood}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, neighborhood}}>
          <.link
            phx-click={JS.push("delete", value: %{id: neighborhood.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Neighborhoods")
     |> stream(:neighborhoods, list_neighborhoods())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    neighborhood = Listings.get_neighborhood!(id)
    {:ok, _} = Listings.delete_neighborhood(neighborhood)

    {:noreply, stream_delete(socket, :neighborhoods, neighborhood)}
  end

  defp list_neighborhoods() do
    Listings.list_neighborhoods()
  end
end
