CREATE TABLE [etl].[ETL_Execution_Log] (
    [execution_id]    BIGINT         IDENTITY NOT NULL,
    [batch_id]        VARCHAR (100)  NOT NULL,
    [pipeline_run_id] VARCHAR (100)  NOT NULL,
    [source_table]    VARCHAR (200)  NOT NULL,
    [target_table]    VARCHAR (200)  NOT NULL,
    [load_type]       VARCHAR (20)   NOT NULL,
    [start_time]      DATETIME2 (6)  NOT NULL,
    [end_time]        DATETIME2 (6)  NULL,
    [status]          VARCHAR (20)   NOT NULL,
    [rows_extracted]  BIGINT         NULL,
    [rows_written]    BIGINT         NULL,
    [last_watermark]  DATETIME2 (6)  NULL,
    [new_watermark]   DATETIME2 (6)  NULL,
    [error_message]   VARCHAR (4000) NULL,
    [retry_count]     INT            NULL
);


GO

ALTER TABLE [etl].[ETL_Execution_Log]
    ADD CONSTRAINT [PK_ETL_Execution_Log] PRIMARY KEY NONCLUSTERED ([execution_id] ASC) NOT ENFORCED;


GO