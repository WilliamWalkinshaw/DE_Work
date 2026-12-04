CREATE TABLE [dbo].[ETL_Control] (
    [control_id]                INT           NOT NULL,
    [source_table]              VARCHAR (200) NOT NULL,
    [target_table]              VARCHAR (200) NOT NULL,
    [target_layer]              VARCHAR (200) NOT NULL,
    [load_type]                 VARCHAR (20)  NOT NULL,
    [watermark_column]          VARCHAR (100) NULL,
    [last_successful_watermark] DATETIME2 (6) NULL,
    [primary_key_columns]       VARCHAR (500) NULL,
    [last_successful_batch_id]  VARCHAR (100) NULL,
    [last_success_at]           DATETIME2 (6) NULL,
    [is_active]                 BIT           NOT NULL
);


GO

