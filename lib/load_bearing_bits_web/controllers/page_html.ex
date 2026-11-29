defmodule LoadBearingBitsWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use LoadBearingBitsWeb, :html

  alias LoadBearingBits.{Collections, Topics}

  embed_templates "page_html/*"

  def pluralize(1, word), do: "1 #{word}"
  def pluralize(n, word), do: "#{n} #{word}s"

  @doc """
  A row in a list of topics: number, title, summary, arrow. Used on the topic, collection,
  tag and articles pages. `number` is the row's position in the list it's rendered in,
  so every list counts from 01.
  """
  attr :topic, :map, required: true
  attr :number, :integer, required: true

  def topic_entry(assigns) do
    ~H"""
    <.link
      id={"topic-#{@topic.id}"}
      navigate={Topics.entry_path(@topic)}
      class="lbb-topic-entry"
    >
      <span class="lbb-topic-entry-number">{String.pad_leading("#{@number}", 2, "0")}</span>
      <div class="lbb-topic-entry-body">
        <h3 class="lbb-topic-entry-title">
          {@topic.label} <span class="lbb-topic-entry-arrow" aria-hidden="true">&rarr;</span>
        </h3>
        <p class="lbb-topic-entry-description">{@topic.description}</p>
        <div class="lbb-topic-entry-badges">
          <Layouts.type_badge kind={@topic.kind} />
          <Layouts.tag_labels tags={LoadBearingBits.Tags.for_topic(@topic)} />
        </div>
      </div>
    </.link>
    """
  end

  @doc "Heading for a landing page section, with an optional \"see all\" link."
  attr :id, :string, required: true
  attr :title, :string, required: true
  attr :link, :string, default: nil
  attr :link_label, :string, default: nil
  slot :tagline

  def section_heading(assigns) do
    ~H"""
    <div class="lbb-landing-heading">
      <div>
        <h2 id={@id} class="lbb-landing-heading-title">{@title}</h2>
        <p :if={@tagline != []} class="lbb-landing-heading-tagline">{render_slot(@tagline)}</p>
      </div>
      <.link :if={@link} navigate={@link} class="lbb-landing-heading-link">
        {@link_label} <span aria-hidden="true">&rarr;</span>
      </.link>
    </div>
    """
  end

  def collection_path(collection), do: Collections.path(collection)
end
