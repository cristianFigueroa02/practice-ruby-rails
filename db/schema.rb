# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_26_192133) do
  create_table "categorias", force: :cascade do |t|
    t.boolean "activa", default: true, null: false
    t.string "color", default: "#000000"
    t.datetime "created_at", null: false
    t.text "descripcion"
    t.string "nombre", null: false
    t.integer "posicion", default: 0
    t.decimal "presupuesto", precision: 10, scale: 2, default: "0.0"
    t.datetime "updated_at", null: false
    t.index ["nombre"], name: "index_categorias_on_nombre", unique: true
  end

  create_table "categories", force: :cascade do |t|
    t.boolean "active"
    t.decimal "budget"
    t.string "color"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.integer "position"
    t.string "second_color"
    t.datetime "updated_at", null: false
  end

  create_table "tareas", force: :cascade do |t|
    t.boolean "completada"
    t.datetime "created_at", null: false
    t.text "descripcion"
    t.string "titulo"
    t.datetime "updated_at", null: false
  end

  create_table "tasks", force: :cascade do |t|
    t.integer "category_id", null: false
    t.boolean "completed"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_tasks_on_category_id"
  end

  add_foreign_key "tasks", "categories"
end
