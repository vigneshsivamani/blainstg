create or replace PACKAGE WD_INV_ADJ_UPLOAD_PKG 
AS

l_skip_rows      NUMBER := NVL(wd_restapi_util_pkg.get_tmpl_wksht_skiprows('INV_ADJ_UPLOAD'),3);
---------------------------------------------------------------------------------------------
-- PACKAGE Name: WD_INV_ADJ_UPLOAD_PKG
-- Purpose     : This package handles the end-to-end process of inventory adjustment

-- Modification History:                                                     
-- Date         Name                             Modification Description              Version        
-- -----------  ------------------------         ------------------------             ----------         
-- 10-OCT-2025   Vignesh Sivamani                    Initial version                     V1.0
---------------------------------------------------------------------------------------------

---------------------------------------------------------------------------------------------
-- Function Name : validate_template 
-- Purpose       : To validate whether the uploaded template has the correct column order, adheres to the line limit, and is not empty.  
---------------------------------------------------------------------------------------------

    Function validate_template(i_user_id IN VARCHAR2,
                               i_template_key IN VARCHAR2
                               )
				RETURN wd_err_msg_tbl_type;
	
---------------------------------------------------------------------------------------------
-- Function Name : load_data_to_stage 
-- Purpose       : To insert the uploaded template content into the staging table
---------------------------------------------------------------------------------------------
    Function load_data_to_stage (
        i_process_id   IN   NUMBER,
        i_user_id      IN   VARCHAR2,
        i_template_key IN VARCHAR2
           )RETURN VARCHAR2;

---------------------------------------------------------------------------------------------
-- Function Name : validate_data 
-- Purpose       : To validating to the records in staging tables before API sevices
---------------------------------------------------------------------------------------------
    Function validate_data (
        i_process_id   IN   NUMBER,
        i_user_id      IN   VARCHAR2
            )RETURN VARCHAR2;

------------------------------------------------------------------------------------------------
-- Name     : validate_stock
-- Purpose  : This function will be check available stock based on the reason code in SIOCS
------------------------------------------------------------------------------------------------
function validate_stock(
            p_item_id varchar2, 
	        p_store_id NUMBER,
			p_qty NUMBER,
			p_reason_code number
            ) return varchar2;
---------------------------------------------------------------------------------------------
-- Function Name : create_inv_adj
-- Purpose       : To create Inventory adjustment in SIOCS
---------------------------------------------------------------------------------------------

Function create_inv_adj
       (
        i_process_id   IN   NUMBER,
        i_user_id      IN   VARCHAR2
      ) RETURN VARCHAR2;

---------------------------------------------------------------------------------------------
-- Procedure Name : process 
-- Purpose        : This procedure consolidates all functionalities and handles asynchronous processing
---------------------------------------------------------------------------------------------
Procedure process(
           i_process_id   IN   NUMBER,
           i_user_id      IN   VARCHAR2
          );

---------------------------------------------------------------------------------------------
-- Procedure Name : retry_process 
-- Purpose        : To reprocess the unprocessed Inv. adjustment records
---------------------------------------------------------------------------------------------
    Procedure retry_process;

END WD_INV_ADJ_UPLOAD_PKG;
/