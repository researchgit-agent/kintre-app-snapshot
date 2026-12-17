# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
[
  { body_part: "胸", name: "ベンチプレス", equipment_types: %w[ダンベル バーベル スミスマシン] },
  { body_part: "胸", name: "フライ", equipment_types: %w[ダンベル] },
  { body_part: "胸", name: "インクラインベンチプレス", equipment_types: %w[ダンベル バーベル スミスマシン] },
  { body_part: "背中", name: "デッドリフト", equipment_types: %w[バーベル] },
  { body_part: "背中", name: "懸垂", equipment_types: [] },
  { body_part: "背中", name: "ラットプルダウン", equipment_types: [] },
  { body_part: "肩", name: "ショルダープレス", equipment_types: %w[ダンベル バーベル スミスマシン] },
  { body_part: "肩", name: "サイドレイズ", equipment_types: %w[ダンベル] },
  { body_part: "腕", name: "カール", equipment_types: %w[ダンベル バーベル] },
  { body_part: "腕", name: "トライセプスエクステンション", equipment_types: %w[ダンベル バーベル] },
  { body_part: "脚", name: "スクワット", equipment_types: %w[バーベル スミスマシン] },
  { body_part: "脚", name: "レッグプレス", equipment_types: [] },
  { body_part: "脚", name: "レッグカール", equipment_types: [] },
  { body_part: "腹", name: "クランチ", equipment_types: [] },
  { body_part: "腹", name: "レッグレイズ", equipment_types: [] },
].each do |attrs|
  Exercise.find_or_create_by!(name: attrs[:name]) do |e|
    e.body_part = attrs[:body_part]
    e.equipment_types = attrs[:equipment_types]
  end
end
