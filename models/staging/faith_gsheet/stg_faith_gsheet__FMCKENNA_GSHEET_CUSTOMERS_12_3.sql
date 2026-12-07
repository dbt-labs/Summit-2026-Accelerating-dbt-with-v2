with 

source as (

    select * from {{ source('faith_gsheet', 'FMCKENNA_GSHEET_CUSTOMERS_12_3') }}

),

renamed as (

    select
        _row,
        _fivetran_synced,
        notes,
        monthly_spend_,
        full_name,
        state_region,
        phone_,
        city,
        plan_type,
        zip_postcode,
        street_address,
        cust_id,
        signup_date,
        e_mail_address

    from source

)

select * from renamed