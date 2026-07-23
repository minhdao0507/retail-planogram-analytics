select
    item_id,
    category_true,
    source_file,
    brand_desc,
    sub_brand_desc,
    cena_zakupu_3net       as purchase_price,
    cena_sprzedazy_standard as standard_sell_price
from {{ source('raw', 'dim_item') }}
