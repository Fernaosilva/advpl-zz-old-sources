#INCLUDE 'Totvs.ch'
#INCLUDE 'FwMVCDef.ch'
#include "TURA039MDL.CH"

Static Function ModelDef()
	Local aAux			:= {}
	Local oModel   	:= Nil
	Local oStruG6J 	:= FWFormStruct( 1, 'G6J', /*bAvalCampo*/, .F. )
	Local oStruG6I 	:= FWFormStruct( 1, 'G6I', /*bAvalCampo*/, .F. )
	Local oStruG3R 	:= FWFormStruct( 1, 'G3R', /*bAvalCampo*/, .F. )
	Local oStruG3Q 	:= FWFormStruct( 1, 'G3Q', /*bAvalCampo*/, .F. )
	Local oStruG3P 	:= FWFormStruct( 1, 'G3P', /*bAvalCampo*/, .F. )
	Local oStruG3S 	:= FWFormStruct( 1, 'G3S', /*bAvalCampo*/, .F. )
	Local oStruG3T 	:= FWFormStruct( 1, 'G3T', /*bAvalCampo*/, .F. )
	Local oStruG44 	:= FWFormStruct( 1, 'G44', /*bAvalCampo*/, .F. )
	Local oStruG45 	:= FWFormStruct( 1, 'G45', /*bAvalCampo*/, .F. )
	Local oStruG46 	:= FWFormStruct( 1, 'G46', /*bAvalCampo*/, .F. )
	Local oStruG47 	:= FWFormStruct( 1, 'G47', /*bAvalCampo*/, .F. )
	Local oStruG49 	:= FWFormStruct( 1, 'G49', /*bAvalCampo*/, .F. )
	Local oStruG4A 	:= FWFormStruct( 1, 'G4A', /*bAvalCampo*/, .F. )
	Local oStruG4B 	:= FWFormStruct( 1, 'G4B', /*bAvalCampo*/, .F. )
	Local oStruG48A	:= FWFormStruct( 1, 'G48', /*bAvalCampo*/, .F. )
	Local oStruG48B	:= FWFormStruct( 1, 'G48', /*bAvalCampo*/, .F. )
	Local oStruG4E 	:= FWFormStruct( 1, 'G4E', /*bAvalCampo*/, .F. )
	Local oStruG4CA	:= FWFormStruct( 1, 'G4C', /*bAvalCampo*/, .F. )
	Local oStruG4CB	:= FWFormStruct( 1, 'G4C', /*bAvalCampo*/, .F. )
	Local oStruG4D 	:= FWFormStruct( 1, 'G4D', /*bAvalCampo*/, .F. )
	Local oStruG9KA	:= FWFormStruct( 1, 'G9K', /*bAvalCampo*/, .F. )
	Local oStruG9KB	:= FWFormStruct( 1, 'G9K', /*bAvalCampo*/, .F. )
	Local oStrEntid := FWFormModelStruct():New()

	Local bLoad 	:= {|oFieldModel, lCopy| Tur34Ent(oFieldModel, lCopy)}
	Local bCommit	:= {|oModel| TA039ACom(oModel) }
	Local bPosValid	:= {|oModel| TA039PVld(oModel) }
	
	//Altera a estrutura obtida através do FwFormStruct
	TA034StruM( 	oStruG3P, oStruG3Q, oStruG3R, oStruG3S, oStruG3T, /*oStruG3U*/, /*oStruG3V*/, /*oStruG3W*/, /*oStruG3X*/, /*oStruG3Y*/, /*oStruG3Z*/,;
		/*oStruG40*/, /*oStruG41*/, /*oStruG42*/, /*oStruG43*/, oStruG44, oStruG45, oStruG46, oStruG47, oStruG4A, oStruG4B, oStruG48A,;
		oStruG48B, oStruG49, oStruG4E, oStruG4CA, oStruG4CB, oStrEntid, oStruG4D, oStruG9KA, oStruG9KB)

	oStruG3Q:SetProperty('G3Q_PRECAG',MODEL_FIELD_OBRIGAT,.F.)

	oStruG4E:SetProperty('G4E_TARUTI',MODEL_FIELD_VALID,{|| .T. })
	oStruG4E:SetProperty('G4E_TARPAG',MODEL_FIELD_VALID,{|| .T. })
	oStruG4E:SetProperty('G4E_TPGINT',MODEL_FIELD_VALID,{|| .T. })
	oStruG48A:SetProperty('G48_SEGNEG',MODEL_FIELD_INIT,{|| "" })
	oStruG48B:SetProperty('G48_SEGNEG',MODEL_FIELD_INIT,{|| "" })
	oStruG48A:SetProperty('G48_VLACD',MODEL_FIELD_VALID,{|| .T. })
	oStruG48B:SetProperty('G48_VLACD',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_VLFIM',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_TOTREC',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_TARIFA',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_TAXA',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_EXTRAS',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_VLRIMP',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_TXREE',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_VLRSER',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_TAXADU',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_TXFORN',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_VLCOMI',MODEL_FIELD_VALID,{|| .T. })
	oStruG3R:SetProperty('G3R_VLINCE',MODEL_FIELD_VALID,{|| .T. })

	oStruG3P:SetProperty( "*" ,	MODEL_FIELD_OBRIGAT,.F.)
	oStruG3R:SetProperty( "*" ,	MODEL_FIELD_OBRIGAT,.F.)
	oStruG6I:SetProperty( "*" ,	MODEL_FIELD_OBRIGAT,.F.)


	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New('TURA039MDL', /*bPreValidacao*/, bPosValid, bCommit, /*bCancel*/ )

	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription( STR0001 )	//"Conciliação Aérea"


	// Adiciona ao modelo uma estrutura de formulário de edição por campo
	oModel:AddFields( 'G6J_MASTER', /*cOwner*/, oStruG6J, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	oModel:GetModel( "G6J_MASTER" ):SetDescription( STR0001 ) //"Conciliação Aérea"	


	oModel:AddGrid( 'G6I_ITENS', 	'G6J_MASTER', oStruG6I, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G6I_ITENS', { { 'G6I_FILIAL', 'xFilial( "G6I" ) ' } ,;
		{ 'G6I_CONCIL', 'G6J_CONCIL'        } } , G6I->( IndexKey( 7 ) ) )
	oModel:GetModel( 'G6I_ITENS' ):SetOptional(.T.)
	oModel:GetModel( 'G6I_ITENS' ):SetNoInsertLine(.T.)
	oModel:GetModel( 'G6I_ITENS' ):SetNoDeleteLine(.T.)
	oModel:GetModel( "G6I_ITENS" ):SetDescription( STR0002  ) //"Itens da Fatura (Bilhetes)"


	//Documento de reserva
	oModel:AddGrid( 'G3R_ITENS', 	'G6I_ITENS', oStruG3R, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G3R_ITENS', {	{ 'G3R_FILCON' , 'G6J_FILIAL' 			} ,;
											{ 'G3R_CONCIL' , 'G6J_CONCIL'        	} ,;
										{ 'G3R_MSFIL'	, 'G6I_FILDR'			} ,;
										{ 'G3R_NUMID'	 , 'G6I_NUMID'			} ,;
										{ 'G3R_IDITEM' , 'G6I_IDITEM'			} } ,G3R->( IndexKey( 2 ) ) )
	oModel:GetModel( 'G3R_ITENS' ):SetOptional(.T.)
	oModel:GetModel( 'G3R_ITENS' ):SetNoInsertLine(.T.)
	oModel:GetModel( 'G3R_ITENS' ):SetNoDeleteLine(.T.)
	oModel:GetModel( 'G3R_ITENS' ):SetDescription( STR0003  ) //"Documentos de Reserva"

	//Registro de Venda
	oModel:AddFields( 'G3P_FIELDS', 'G3R_ITENS', oStruG3P )
	oModel:SetRelation( 'G3P_FIELDS', { { 'G3P_FILIAL', 'G3R_FILIAL' 	} ,;
		{ 'G3P_NUMID' , 'G3R_NUMID' 	} }, G3P->( IndexKey( 1 ) ) )
	oModel:GetModel( 'G3P_FIELDS' ):SetOnlyQuery(.T.)
	oModel:GetModel( 'G3P_FIELDS' ):SetOptional( .T. )

	//Itens de venda
	oModel:AddGrid( 'G3Q_ITENS'	, 	'G3R_ITENS', oStruG3Q, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G3Q_ITENS', {	{ 'G3Q_FILIAL', 'G3R_FILIAL' },;
		{ 'G3Q_NUMID' , 'G3R_NUMID'  },;
		{ 'G3Q_IDITEM', 'G3R_IDITEM' },;
		{ 'G3Q_NUMSEQ', 'G3R_NUMSEQ' } }, G3Q->( IndexKey( 1 ) ) )
	oModel:GetModel( 'G3Q_ITENS' ):SetOptional( .T. )
	oModel:GetModel( 'G3Q_ITENS' ):SetNoInsertLine(.T.)
	oModel:GetModel( 'G3Q_ITENS' ):SetNoDeleteLine(.T.)

	oModel:AddGrid( 'G3S_ITENS', 'G3R_ITENS', oStruG3S, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G3S_ITENS', {	{ 'G3S_FILIAL', 'G3R_FILIAL' 	},;
		{ 'G3S_NUMID' , 'G3R_NUMID'		},;
		{ 'G3S_IDITEM', 'G3R_IDITEM'	},;
		{ 'G3S_NUMSEQ', 'G3R_NUMSEQ'	},;
		{ 'G3S_CONINU', '""'				} }, G3S->( IndexKey(1) ) )
	oModel:GetModel('G3S_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G3T_ITENS', 'G3R_ITENS', oStruG3T, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G3T_ITENS', { { 'G3T_FILIAL', 'G3R_FILIAL'	},;
		{ 'G3T_NUMID' , 'G3R_NUMID'		},;
		{ 'G3T_IDITEM', 'G3R_IDITEM'	},;
		{ 'G3T_NUMSEQ', 'G3R_NUMSEQ'	},;
		{ 'G3T_CONINU', '""'				} }, G3T->( IndexKey(1) ) )
	oModel:GetModel('G3T_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G44_ITENS', 'G3R_ITENS', oStruG44, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G44_ITENS', {	{ 'G44_FILIAL', 'G3R_FILIAL'		},;
		{ 'G44_NUMID' , 'G3R_NUMID'			},;
		{ 'G44_IDITEM', 'G3R_IDITEM'		},;
		{ 'G44_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G44_CONINU', "''"					} }, G44->( IndexKey(1) ) )
	oModel:GetModel('G44_ITENS'):SetNoInsertLine(.T.)
	oModel:GetModel('G44_ITENS'):SetNoDeleteLine(.T.)
	oModel:GetModel('G44_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G45_ITENS', 'G3R_ITENS', oStruG45, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G45_ITENS', {	{ 'G45_FILIAL', 'G3R_FILIAL'		},;
		{ 'G45_NUMID' , 'G3R_NUMID'			},;
		{ 'G45_IDITEM', 'G3R_IDITEM'		},;
		{ 'G45_NUMSEQ', 'G3R_NUMSEQ'		} }, G45->( IndexKey(1) ) )
	oModel:GetModel('G45_ITENS'):SetUniqueLine( {'G45_SEQ'} )
	oModel:GetModel('G45_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G46_ITENS', 'G3R_ITENS', oStruG46, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G46_ITENS', {	{ 'G46_FILIAL', 'G3R_FILIAL'		},;
		{ 'G46_NUMID' , 'G3R_NUMID'			},;
		{ 'G46_IDITEM', 'G3R_IDITEM'		},;
		{ 'G46_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G46_CONINU', "''"					} }, G46->( IndexKey(1) ) )
	oModel:GetModel('G46_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G47_ITENS', 'G3R_ITENS', oStruG47, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G47_ITENS', { { 'G47_FILIAL', 'G3R_FILIAL'		},;
		{ 'G47_NUMID' , 'G3R_NUMID'			},;
		{ 'G47_IDITEM', 'G3R_IDITEM'		},;
		{ 'G47_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G47_CONINU', "''"					} }, G47->( IndexKey(1) ) )
	oModel:GetModel('G47_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G49_ITENS', 'G3R_ITENS', oStruG49, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G49_ITENS', {	{ 'G49_FILIAL', 'G3R_FILIAL'		},;
		{ 'G49_NUMID' , 'G3R_NUMID'			},;
		{ 'G49_IDITEM', 'G3R_IDITEM'		},;
		{ 'G49_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G49_CONINU', "''"					} }, G49->( IndexKey(1) ) )
	oModel:GetModel('G49_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G4B_ITENS', 'G3S_ITENS', oStruG4B, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G4B_ITENS', {	{ 'G4B_FILIAL', 'G3R_FILIAL'		},;
		{ 'G4B_NUMID' , 'G3R_NUMID'			},;
		{ 'G4B_IDITEM', 'G3R_IDITEM'		},;
		{ 'G4B_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G4B_CLIENT', 'G3Q_CLIENT'		},;
		{ 'G4B_CODPAX', 'G3S_CODPAX'		} }, G4B->( IndexKey(1) ) )
	oModel:GetModel('G4B_ITENS'):SetNoInsertLine(.T.)
	oModel:GetModel('G4B_ITENS'):SetNoDeleteLine(.T.)
	oModel:GetModel('G4B_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G4A_ITENS', 'G3R_ITENS', oStruG4A, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G4A_ITENS', {	{ 'G4A_FILIAL', 'G3R_FILIAL'		},;
		{ 'G4A_NUMID' , 'G3R_NUMID'			},;
		{ 'G4A_IDITEM', 'G3R_IDITEM'		},;
		{ 'G4A_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G4A_CLIENT', 'G3Q_CLIENT'		},;
		{ 'G4A_CONINU',"''"					} }, G4A->( IndexKey(1) ) )
	oModel:GetModel('G4A_ITENS'):SetUniqueLine({'G4A_LOJA','G4A_TPENT','G4A_ITEM'})
	oModel:GetModel('G4A_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G48A_ITENS', 'G3R_ITENS', oStruG48A, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G48A_ITENS',{	{ 'G48_FILIAL', 'G3R_FILIAL'		},;
		{ 'G48_NUMID' , 'G3R_NUMID'			},;
		{ 'G48_IDITEM', 'G3R_IDITEM'		},;
		{ 'G48_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G48_CLIFOR', "'1'"				},;
		{ 'G48_CONINU', "''"					},;
		{ 'G48_CODAPU', "''"					} }, G48->( IndexKey(1) ) )
	oModel:GetModel('G48A_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G48B_ITENS', 'G3R_ITENS', oStruG48B, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G48B_ITENS', { { 'G48_FILIAL', 'G3R_FILIAL'		},;
		{ 'G48_NUMID' , 'G3R_NUMID'		},;
		{ 'G48_IDITEM', 'G3R_IDITEM'		},;
		{ 'G48_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G48_CLIFOR', "'2'"				},;
		{ 'G48_CONINU', "''"					},;
		{ 'G48_CODAPU', "''"					} }, G48->( IndexKey(1) ) )
	oModel:GetModel('G48B_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G4E_ITENS', 'G3R_ITENS', oStruG4E, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G4E_ITENS', { { 'G4E_FILIAL', 'G3R_FILIAL'		},;
		{ 'G4E_NUMID' , 'G3R_NUMID'			},;
		{ 'G4E_IDITEM', 'G3R_IDITEM'		},;
		{ 'G4E_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G4E_CONINU', "''"					} }, G4E->( IndexKey(1) ) )
	oModel:GetModel('G4E_ITENS'):SetNoInsertLine(.T.)
	oModel:GetModel('G4E_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G4CA_ITENS', 'G3R_ITENS', oStruG4CA, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G4CA_ITENS', { { 'G4C_FILIAL', 'G3R_FILIAL'		},;
		{ 'G4C_NUMID' , 'G3R_NUMID'		},;
		{ 'G4C_IDITEM', 'G3R_IDITEM'		},;
		{ 'G4C_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G4C_CLIFOR', "'1'"				},;
		{ 'G4C_CONINU', "''"					},;
		{ 'G4C_CODAPU', "''"					}  } ,G4C->( IndexKey(1) ) )
	oModel:GetModel('G4CA_ITENS'):SetNoInsertLine(.T.)
	oModel:GetModel('G4CA_ITENS'):SetNoDeleteLine(.T.)
	oModel:GetModel('G4CA_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G4CB_ITENS', 'G3R_ITENS', oStruG4CB, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G4CB_ITENS', { { 'G4C_FILIAL', 'G3R_FILIAL'		},;
		{ 'G4C_NUMID' , 'G3R_NUMID'		},;
		{ 'G4C_IDITEM', 'G3R_IDITEM'		},;
		{ 'G4C_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G4C_CLIFOR', "'2'"				},;
		{ 'G4C_CONINU', "''"					},;
		{ 'G4C_CODAPU', "''"					}  }, G4C->( IndexKey(1) ) )
	oModel:GetModel('G4CB_ITENS'):SetNoInsertLine(.T.)
	oModel:GetModel('G4CB_ITENS'):SetNoDeleteLine(.T.)
	oModel:GetModel('G4CB_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G4D_ITENS', 'G3R_ITENS', oStruG4D, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G4D_ITENS', { { 'G4D_FILIAL', 'G3R_FILIAL'		},;
		{ 'G4D_NUMID' , 'G3R_NUMID'			},;
		{ 'G4D_IDITEM', 'G3R_IDITEM'		},;
		{ 'G4D_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G4D_CONINU', "''"					} }, G4D->( IndexKey(1) ) )
	oModel:GetModel('G4D_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G9KA_ITENS', 'G3R_ITENS', oStruG9KA, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation('G9KA_ITENS', { { 'G9K_FILIAL', 'G3R_FILIAL'		},;
		{ 'G9K_NUMID' , 'G3R_NUMID'			},;
		{ 'G9K_IDITEM', 'G3R_IDITEM'		},;
		{ 'G9K_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G9K_CLIFOR', "'1'"				},;
		{ 'G9K_CONINU', "''"					} }, G9K->( IndexKey(1) ) )
	oModel:GetModel('G9KA_ITENS'):SetNoInsertLine(.T.)
	oModel:GetModel('G9KA_ITENS'):SetNoDeleteLine(.T.)
	oModel:GetModel('G9KA_ITENS'):SetOptional(.T.)

	oModel:AddGrid( 'G9KB_ITENS', 'G3R_ITENS', oStruG9KB, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation('G9KB_ITENS', {	{ 'G9K_FILIAL', 'G3R_FILIAL'		},;
		{ 'G9K_NUMID' , 'G3R_NUMID'			},;
		{ 'G9K_IDITEM', 'G3R_IDITEM'		},;
		{ 'G9K_NUMSEQ', 'G3R_NUMSEQ'		},;
		{ 'G9K_CLIFOR', "'2'"				},;
		{ 'G9K_CONINU', "''"					} }, G9K->( IndexKey(1) ) )
	oModel:GetModel('G9KB_ITENS'):SetNoInsertLine(.T.)
	oModel:GetModel('G9KB_ITENS'):SetNoDeleteLine(.T.)
	oModel:GetModel('G9KB_ITENS'):SetOptional(.T.)

	// Adiciona ao modelo uma estrutura de formulário de edição por campo
	oModel:AddFields('ENTIDADE',"G3Q_ITENS", oStrEntid,{|oMdl,cAcao,cCampo| Tur034EdtVld(oMdl,,cAcao,cCampo) }, /*bPosValidacao*/, bLoad /*bCarga*/ )
	oModel:GetModel('ENTIDADE'):SetDescription( STR0004 ) //'Entidade'
	oModel:SetRelation('ENTIDADE',{{"G3Q_FILIAL","G3Q_FILIAL"},{"G3Q_NUMID","G3Q_NUMID"},{"G3Q_NUMSEQ","G3Q_NUMSEQ"}},G3Q->(IndexKey(1)))
	oModel:GetModel('ENTIDADE'):SetOptional(.T.)
	oModel:GetModel('ENTIDADE'):SetOnlyQuery(.T.)


	//Filtros específicos
	oModel:GetModel( 'G3R_ITENS' ):SetLoadFilter( { { 'G3R_TPSEG'	, "'1'", MVC_LOADFILTER_EQUAL } } )
	oModel:GetModel( 'G6I_ITENS' ):SetLoadFilter( { { 'G6I_SITUAC'	, "'1'", MVC_LOADFILTER_NOT_EQUAL } } )

	oModel:SetVldActivate( {|oModel| Tura039Act( oModel ) } )
	oModel:SetOnDemand(.T.)

Return oModel



/*/{Protheus.doc} ViewDef
ViewDef
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function ViewDef()
	Local oStruG6J  := FWFormStruct( 2, 'G6J' )
	Local oStruG6I  := FWFormStruct( 2, 'G6I' )
	Local oStruG3R  := FWFormStruct( 2, 'G3R' )
	Local oStruG48A 	:= FWFormStruct( 2, 'G48' )
	Local oStruG48B 	:= FWFormStruct( 2, 'G48' )
	
	Local oModel   := FWLoadModel( "TURA039MDL" )
	Local oView	   := Nil
		
	oStruG3R:SetProperty('G3R_DESPOP'  ,MVC_VIEW_CANCHANGE	 ,.T.)
	oStruG48A:SetProperty( "G48_RECCON"	, MVC_VIEW_ORDEM	  	, "00")	
	oStruG48B:SetProperty( "G48_RECCON"	, MVC_VIEW_ORDEM	  	, "00")

	
	TA034StruV( /*oStruG3Q*/,/*oStruG4CA*/, /*oStruG4CB*/, /*oStruG3T*/, /*oStruG3U*/, /*oStruG3V*/, /*oStruG3W*/, /*oStruG3Y*/, /*oStruG3Z*/,/*oStruG40*/, /*oStruG41*/, /*oStruG42*/, /*oStruG43*/, oStruG48A, oStruG48B, /*oStruG4B*/, /*oStruG3X*/  )
	
	// Cria o objeto de View
	oView := FWFormView():New()

	// Define qual o Modelo de dados será utilizado
	oView:SetModel( oModel )

	oView:AddField( 'VIEW_G6J', oStruG6J, 'G6J_MASTER' )

	oView:AddGrid(  'VIEW_G6I', oStruG6I, 'G6I_ITENS' )
	oView:EnableTitleView( "VIEW_G6I",STR0002) //"Itens da Fatura(Bilhetes)"

	oView:AddGrid( 'VIEW_G3R', oStruG3R, 'G3R_ITENS' )
	oView:EnableTitleView( "VIEW_G3R",STR0003) //"Documentos de Reserva"

	oView:AddGrid( 'VIEW_G48A'	, oStruG48A		, 'G48A_ITENS' )
	oView:AddIncrementField("G48A_ITENS","G48_APLICA")

	oView:AddGrid( 'VIEW_G48B'	, oStruG48B		, 'G48B_ITENS' )
	oView:AddIncrementField("G48B_ITENS","G48_APLICA")
		
	// Divisão Horizontal
	oView:CreateHorizontalBox( 'ALL',100 )
	oView:CreateFolder('FOLDER_ALL'	,'ALL')

	// Pastas
	oView:AddSheet('FOLDER_ALL','ABA_ALL_CABEC'		,	STR0005	) //"Conciliação" 
	oView:AddSheet('FOLDER_ALL','ABA_ALL_ITENS'		,	STR0006	) //"Itens Conciliação" 
	
	oView:AddSheet('FOLDER_ALL','ABA_ALL_ACO'		,	STR0007	) //"Acordos" 

	oView:CreateHorizontalBox( 'BOX_G48A'		, 050, , , 'FOLDER_ALL','ABA_ALL_ACO'		)
	oView:CreateHorizontalBox( 'BOX_G48B'		, 050, , , 'FOLDER_ALL','ABA_ALL_ACO'		)
		
	oView:CreateHorizontalBox( 'BOX_G6J'		, 100, , , 'FOLDER_ALL','ABA_ALL_CABEC'		)
	oView:CreateHorizontalBox( 'BOX_G6I'		, 070, , , 'FOLDER_ALL','ABA_ALL_ITENS'		)
	oView:CreateHorizontalBox( 'BOX_G3R'		, 030, , , 'FOLDER_ALL','ABA_ALL_ITENS'		)


	oView:SetOwnerView( 'VIEW_G6J' 	, 'BOX_G6J' )
	oView:SetOwnerView( 'VIEW_G6I' 	, 'BOX_G6I' )
	oView:SetOwnerView( 'VIEW_G3R' 	, 'BOX_G3R' )
	
	oView:SetOwnerView( 'VIEW_G48A' 	, 'BOX_G48A' )
	oView:SetOwnerView( 'VIEW_G48B' 	, 'BOX_G48B' )
		
	oView:ShowUpdateMsg(.F.)

 Return oView
 
 /*/{Protheus.doc} TA039ACom
Commit.
@author Enaldo Cardoso Junior
@since 12/02/2015
@version 1.0
/*/
Function TA039ACom(oModel)

	Local oMdlTUR038 	:= Nil
	Local oModelG3R	:= Nil
	Local oModelG6I	:= oModel:GetModel("G6I_ITENS")

	Local nX		 := 1
	Local nOperation := oModel:GetOperation()

	Local lRet		 := .T.
	Local lAssocMetas:= FwIsInCallStack("TURA039M")
	Local lLibItFin		:= SuperGetMV( 'MV_TURLIFA',, .T. )
	Local lAltFOP		:= .F.

	If nOperation == MODEL_OPERATION_INSERT .Or.  nOperation == MODEL_OPERATION_UPDATE

		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_DELETE
		For nX := 1 to oModelG6I:Length()
			oModelG6I:GoLine( nX )	
		
			If lLibItFin .And. T39LibIfEn( oModel, .T. ) 				
				TurHelp( I18N( STR0008,{oModelG6I:GetValue( 'G6I_ITEM' )}) , STR0009, "T39NODES" ) //"Itens liberados do item #1[item fatura]# j� foram apurados ou finalizados."###"Estorne o faturamento ou apura��o antes de prosseguir."
				lRet := .F.
				Exit
						
			EndIf
								
			//Vefirica se houve alteração de FOP
			If T39HasAltFOP( oModel )
				lAltFOP := .T.
				If !TA39JCAlFO(.T., .F.)
					TurHelp( I18N( STR0010,{oModelG6I:GetValue( 'G6I_ITEM' )}), STR0011, "T39NODES2" ) //"Não foi possível realizar o estorno da alteração da FOP do item #1[Item Fatura]#."###"Realize o estorno da alteração de FOP pela alteração da conciliação."
					lRet := .F.
					Exit
				EndIf		
			EndIf
								
		Next
		
		//Caso tenha sido cancelada as alterações de FOP, atualiza os itens do modelo
		If lAltFOP
			oModel:DeActivate()
			oModel:Activate()
		EndIf

		If lRet
			BEGIN TRANSACTION
	
				oModel:GetModel('G3P_FIELDS'):SetOnlyQuery(.T.)
				oModel:GetModel('G6I_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G3R_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G3Q_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G3S_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G3T_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G44_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G45_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G46_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G47_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G49_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G4B_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G4A_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G48A_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G48B_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G4E_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G4CA_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G4CB_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G4D_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G9KA_ITENS'):SetOnlyQuery(.T.)
				oModel:GetModel('G9KB_ITENS'):SetOnlyQuery(.T.)
		
				//Se for associação de metas, deve-se deixar o submodelo G6M_ITENS como somente leitura para não excluir o registro. 
				If ( lAssocMetas )
					oModel:GetModel("G6M_ITENS"):SetOnlyQuery(.T.)
				EndIf			
				
				For nX := 1 to oModel:GetModel("G6I_ITENS"):Length()
			
					oModel:GetModel("G6I_ITENS"):GoLine( nX )
	
					If ( !lAssocMetas )
												
						If !Tur39EsAss( oModel )
							lRet := .F.
							Exit
						EndIf
					
					Else
						
						//Estorno da Associação de Meta. Atualiza os registros de G6M  
						lRet := TA39MEsAsMts(oModel:GetModel("G6I_ITENS"),nX)
						
						If ( lRet )
							lRet := Tur39EsG6I(oModel)
						EndIf
							
						If ( !lRet )
							Exit
						EndIf
						
					EndIf
			
				Next
	
				If lRet
	
					If  oModel:VldData()
						If FwFormCommit(oModel)
							lRet := .T.
						EndIf
					Else
						JurShowErro( oModel:GetModel():GetErrorMessage())
					EndIf
		
				EndIf
	
				If !lRet
				DisarmTransaction()
					Break
			EndIf

			END TRANSACTION

		EndIf

	EndIf

Return lRet

Function TA039PVld(oModel)
	Local lRet	:= .T.
	Local nX	:= 0
	If oModel:GetOperation() == MODEL_OPERATION_DELETE

		G6H->(DbSetOrder(1))//G6H_FILIAL+G6H_FATURA+DTOS(G6H_EMISSA)+G6H_FORNEC+G6H_LOJA
		If POSICIONE('G6H',1,xFilial("G6H")+oModel:GetValue("G6J_MASTER","G6J_FATURA"),'G6H_EFETIV' ) == '1'
			lRet := .F.
			Help(,,"TA039PVld",,STR0012,1,0) //"Fatura dessa Conciliação se encontra efetivada"
		Endif

	Endif 
					
Return lRet
 