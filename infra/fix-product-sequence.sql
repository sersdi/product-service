-- Run while the application is stopped to avoid concurrent inserts.
-- Advance the sequence to at least the largest existing product ID without moving it backwards.
SELECT setval(
    'public.product_id_seq',
    GREATEST(
        (SELECT last_value FROM public.product_id_seq),
        COALESCE(
            (SELECT MAX(id) FROM public.product),
            (SELECT last_value FROM public.product_id_seq)
        )
    ),
    (SELECT is_called FROM public.product_id_seq)
        OR EXISTS (SELECT 1 FROM public.product)
);

