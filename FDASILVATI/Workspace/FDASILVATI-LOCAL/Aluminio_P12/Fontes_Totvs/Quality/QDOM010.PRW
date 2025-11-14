#INCLUDE "INKEY.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "QDOM010.CH"

#DEFINE paALIAS   1
#DEFINE paTABELA  2
#DEFINE paCAMPOS  3

#DEFINE pcHEADER  1
#DEFINE pcSIZE    2
#DEFINE pcTYPE    3
#DEFINE pcCAMPO   4
#DEFINE pcTAMSX3  5
#DEFINE pcDADOS   6

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QDOM010  ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importacao do arquivo txt do sistema celerina              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDOM010()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Aldo       ³18/10/01³ ---- ³ Alterado para prever qdo for gerado valor³±±
±±³            ³        ³      ³ Nulo em valores numericos e gerar os     ³±±
±±³            ³        ³      ³ campos MEMO com as quebras corretas      ³±±
±±³ Eduardo S. ³04/08/02³ ---- ³ Acerto para atualizar os novos aquivos de³±±
±±³            ³        ³      ³ Usuarios/Cargos/Departamentos no Quality.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QDOM010()

IF QaCheckFK() //Checa se existe integridade no banco	
	Return Nil	
Endif	

If MsgYesNo( OemToAnsi(STR0003), OemToAnsi(STR0002) )
   	ProcessaDoc( {|lEnd| QDOM010EXEC(@lEnd) }, OemToAnsi(STR0001), "" )
EndIf

Return Nil
  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ EXECUTE  ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Execute( <cPathTxt> )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QDOM010EXEC(lEnd)

Local cRootPath  := ""
Local cPathTxt   := ""
Local nTxt_File  := 0
Local nTamTxt    := 0
Local nFilePosTxt:= 0
Local nCurrent   := 0
Local nRecords   := 0
Local nBytesTxt  := 0
Local cBufTxt    := ""
Local cTableName := ""
Local aCampos    := { }
  
AADD( aCampos, { "QAA",		"Cod_usr",			 "QAA_MAT"    } )
AADD( aCampos, { "QAA",		"Nom_usr",			 "QAA_NOME"   } )
AADD( aCampos, { "QAA",		"Ape_usr",			 "QAA_APELID" } )
AADD( aCampos, { "QAA",		"Ape_usr",			 "QAA_LOGIN"  } )
AADD( aCampos, { "QAA",		"Cod_unidade",		 "QAA_CC"     } )
AADD( aCampos, { "QAA",		"Cod_cargo",		 "QAA_CODFUN" } )
AADD( aCampos, { "QAA",		"Tpo_rcbto",		 "QAA_TPRCBT" } )
AADD( aCampos, { "QAA",		"Status", 			 "QAA_STATUS" } )

AADD( aCampos, { "QAD",     "Cod_unidade",       "QAD_CUSTO"  } )
AADD( aCampos, { "QAD",     "Des_unidade",       "QAD_DESC"   } )
AADD( aCampos, { "QAD",     "Cod_usr_resp",      "QAD_MAT"    } )
AADD( aCampos, { "QAD",     "Des_status",        "QAD_STATUS" } )

AADD( aCampos, { "QAC",     "Cod_cargo",         "QAC_FUNCAO" } )
AADD( aCampos, { "QAC",     "Des_cargo",         "QAC_DESC"   } )

AADD( aCampos, { "QDA",     "Numero",            "QDA_NUMERO" } )
AADD( aCampos, { "QDA",     "Ano",               "QDA_ANO"    } )
AADD( aCampos, { "QDA",     "Cod_docto",         "QDA_DOCTO"  } )
AADD( aCampos, { "QDA",     "Rev_docto",         "QDA_RV"     } )
AADD( aCampos, { "QDA",     "Dt_Inicio",         "QDA_DTINIC" } )
AADD( aCampos, { "QDA",     "Dt_Final",          "QDA_DTFIM"  } )
AADD( aCampos, { "QDA",     "Local",             "QDA_LOCAL"  } )
AADD( aCampos, { "QDA",     "Cod_instru1",       "QDA_MAT1"   } )
AADD( aCampos, { "QDA",     "Cod_instru2",       "QDA_MAT2"   } )
AADD( aCampos, { "QDA",     "Cod_instru3",       "QDA_MAT3"   } )
AADD( aCampos, { "QDA",     "Dt_treinamento",    "QDA_DTCAD"  } )
AADD( aCampos, { "QDA",     "Dt_fechamento",     "QDA_DTFEC"  } )
AADD( aCampos, { "QDA",     "Obs",               "QDA_OBS"    } )
AADD( aCampos, { "QDA",     "Baixa",             "QDA_BAIXA"  } )

AADD( aCampos, { "QD8",     "Numero",            "QD8_NUMERO" } )
AADD( aCampos, { "QD8",     "Ano",               "QD8_ANO"    } )
AADD( aCampos, { "QD8",     "Cod_unidade",       "QD8_DEPTO"  } )
AADD( aCampos, { "QD8",     "Cod_cargo",         "QD8_CARGO"  } )
AADD( aCampos, { "QD8",     "Cod_usr",           "QD8_MAT"    } )
AADD( aCampos, { "QD8",     "Selecao",           "QD8_SELECA" } )
AADD( aCampos, { "QD8",     "baixa",             "QD8_BAIXA"  } )

AADD( aCampos, { "QDL",     "Numero",            "QDL_NUMERO" } )
AADD( aCampos, { "QDL",     "Ano",               "QDL_ANO"    } )
AADD( aCampos, { "QDL",     "Cod_unidade",       "QDL_DEPTO"  } )
AADD( aCampos, { "QDL",     "Selecao",           "QDL_SELECA" } )

AADD( aCampos, { "QDM",     "Numero",            "QDM_NUMERO" } )
AADD( aCampos, { "QDM",     "Ano",               "QDM_ANO"    } )
AADD( aCampos, { "QDM",     "Cod_unidade",       "QDM_DEPTO"  } )
AADD( aCampos, { "QDM",     "Cod_cargo",         "QDM_CARGO"  } )
AADD( aCampos, { "QDM",     "Selecao",           "QDM_SELECA" } )

AADD( aCampos, { "QD0",     "Cod_Docto",         "QD0_DOCTO"  } )
AADD( aCampos, { "QD0",     "Rev_docto",         "QD0_RV"     } )
AADD( aCampos, { "QD0",     "Cod_usr",           "QD0_MAT"    } )

AADD( aCampos, { "QD1",     "Cod_docto",         "QD1_DOCTO"  } )
AADD( aCampos, { "QD1",     "Rev_docto",         "QD1_RV"     } )
AADD( aCampos, { "QD1",     "Tpo_pend",          "QD1_TPPEND" } )
AADD( aCampos, { "QD1",     "Cod_usr",           "QD1_MAT"    } )
AADD( aCampos, { "QD1",     "Real_pend",         "QD1_PENDEN" } )
AADD( aCampos, { "QD1",     "Cod_unidade",       "QD1_DEPTO"  } )
AADD( aCampos, { "QD1",     "Tpo_distribuicao",  "QD1_TPDIST" } )
AADD( aCampos, { "QD1",     "Dat_real_pend",     "QD1_DTBAIX" } )
AADD( aCampos, { "QD1",     "Criado_em",         "QD1_DTGERA" } )

AADD( aCampos, { "QD2",     "Cod_tpo_docto",     "QD2_CODTP"  } )
AADD( aCampos, { "QD2",     "Des_tpo_docto",     "QD2_DESCTP" } )
AADD( aCampos, { "QD2",     "Cod_unidade_Distr", "QD2_DEPTO"  } )
AADD( aCampos, { "QD2",     "Modelo",            "QD2_MODELO" } )
AADD( aCampos, { "QD2",     "Sigla",             "QD2_SIGLA"  } )

AADD( aCampos, { "QD3",     "Cod_assunto",       "QD3_CODASS" } )
AADD( aCampos, { "QD3",     "Des_assunto",       "QD3_DESCAS" } )

AADD( aCampos, { "QD4",     "Seq_Critica",       "QD4_SEQ"    } )
AADD( aCampos, { "QD4",     "Cod_docto",         "QD4_DOCTO"  } )
AADD( aCampos, { "QD4",     "Rev_docto",         "QD4_RV"     } )
AADD( aCampos, { "QD4",     "Tpo_critica",       "QD4_TPPEND" } )
AADD( aCampos, { "QD4",     "Criado_em",         "QD4_DTINIC" } )
AADD( aCampos, { "QD4",     "Des_critica",       "QD4_CHAVE"  } )
AADD( aCampos, { "QD4",     "Cod_usr",           "QD4_MAT"    } )
AADD( aCampos, { "QD4",     "Real_critica",      "QD4_PENDEN" } )

AADD( aCampos, { "QD6",     "Cod_docto",         "QD6_DOCTO"  } )
AADD( aCampos, { "QD6",     "Rev_docto",         "QD6_RV"     } )
AADD( aCampos, { "QD6",     "Pal_chave",         "QD6_CHAVE"  } )

AADD( aCampos, { "QDB",     "Cod_docto",         "QDB_DOCTO"  } )
AADD( aCampos, { "QDB",     "Rev_docto",         "QDB_RV"     } )
AADD( aCampos, { "QDB",     "Des_refer",         "QDB_DESC"   } )

AADD( aCampos, { "QDC",     "Cod_manual",        "QDC_CODMAN" } )
AADD( aCampos, { "QDC",     "Des_manual",        "QDC_DESC"   } )
AADD( aCampos, { "QDC",     "Cod_tpo_docto",     "QDC_CODTP"  } )
AADD( aCampos, { "QDC",     "Cod_assunto",       "QDC_CODASS" } )

AADD( aCampos, { "QDD",     "Cod_Tpo_Docto",     "QDD_CODTP"  } )
AADD( aCampos, { "QDD",     "Unid_El",           "QDD_DEPTOA" } )
AADD( aCampos, { "QDD",     "Carg_El",           "QDD_CARGOA" } )
AADD( aCampos, { "QDD",     "Unid_Ap",           "QDD_DEPTOA" } )
AADD( aCampos, { "QDD",     "Carg_Ap",           "QDD_CARGOA" } )

AADD( aCampos, { "QDE",     "Cod_docto",         "QDE_DOCTO"  } )
AADD( aCampos, { "QDE",     "Rev_docto",         "QDE_RV"     } )
AADD( aCampos, { "QDE",     "Cod_usr",           "QDE_MATDES" } )
AADD( aCampos, { "QDE",     "Data",              "QDE_DATA"   } )
AADD( aCampos, { "QDE",     "Cod_solicitante",   "QDE_MATSOL" } )
AADD( aCampos, { "QDE",     "MotImpressao",      "QDE_MOTIVO" } )
AADD( aCampos, { "QDE",     "Obsoleto",          "QDE_OBSOL"  } )
AADD( aCampos, { "QDE",     "Tpo_Distr",         "QDE_TPDIST" } )
AADD( aCampos, { "QDE",     "NroCopias",         "QDE_NCOP"   } )
AADD( aCampos, { "QDE",     "Controle",          "QDE_CONTR"  } )

AADD( aCampos, { "QDG",     "Cod_docto",         "QDG_DOCTO"  } )
AADD( aCampos, { "QDG",     "Rev_docto",         "QDG_RV"     } )
AADD( aCampos, { "QDG",     "Cod_unidade",       "QDG_DEPTO"  } )
AADD( aCampos, { "QDG",     "Cod_usr",           "QDG_MAT"    } )
AADD( aCampos, { "QDG",     "Ind_recebto",       "QDG_TPRCBT" } )
AADD( aCampos, { "QDG",     "Nro_Copias",        "QDG_NCOP"   } )
AADD( aCampos, { "QDG_PAS", "Cod_docto",         "QDG_DOCTO"  } )
AADD( aCampos, { "QDG_PAS", "Rev_docto",         "QDG_RV"     } )
AADD( aCampos, { "QDG_PAS", "Cod_Manual",        "QDG_CODMAN" } )

AADD( aCampos, { "QDJ",     "Cod_docto",         "QDJ_DOCTO"  } )
AADD( aCampos, { "QDJ",     "Rev_docto",         "QDJ_RV"     } )
AADD( aCampos, { "QDJ",     "Cod_unidade",       "QDJ_DEPTO"  } )

AADD( aCampos, { "QDH",     "Cod_docto",         "QDH_DOCTO"  } )
AADD( aCampos, { "QDH",     "Ver_docto",         "QDH_RV"     } )
AADD( aCampos, { "QDH",     "Cod_tpo_docto",     "QDH_CODTP"  } )
AADD( aCampos, { "QDH",     "Cod_assunto",       "QDH_CODASS" } )
AADD( aCampos, { "QDH",     "Tit_docto",         "QDH_TITULO" } )
AADD( aCampos, { "QDH",     "Criado_em",         "QDH_DTCAD"  } )
AADD( aCampos, { "QDH",     "Dat_vig_docto",     "QDH_DTVIG"  } )
AADD( aCampos, { "QDH",     "Sit_docto",         "QDH_STATUS" } )
AADD( aCampos, { "QDH",     "Cod_uni_emis",      "QDH_DEPTOE" } )
AADD( aCampos, { "QDH",     "Cod_uni_distr",     "QDH_DEPTOD" } )
AADD( aCampos, { "QDH",     "Dig_cod_usr",       "QDH_MAT"    } )
AADD( aCampos, { "QDH",     "Nom_fis_docto",     "QDH_NOMDOC" } )
AADD( aCampos, { "QDH",     "Finalizado",        "QDH_DTFIM"  } )
AADD( aCampos, { "QDH",     "Obsoleto",          "QDH_OBSOL"  } )
AADD( aCampos, { "QDH",     "DocGerado",         "QDH_DOCGER" } )
AADD( aCampos, { "QDH",     "Objt_docto",        "QDH_MEMO1"  } )
AADD( aCampos, { "QDH",     "Mot_Revisao",       "QDH_MEMO2"  } )
AADD( aCampos, { "QDH",     "Sumario",           "QDH_MEMO3"  } )

AADD( aCampos, { "QDK",     "Pal_chave",         "QDK_CHAVE"  } )

cPathTxt := GetPvProfString( GetEnvServer(), "StartPath", "ERROR", GetADV97() )
cPathTxt += If(Right(cPathTxt,1) <> "\","\","")

cRootPath:= GetPvProfString(GetEnvServer(),"RootPath","ERROR",GetADV97())
cRootPath+= If(Right(cRootPath,1) <> "\","\","")

IF FILE( cPathTxt + "MIGRAQDO.EXE" )
  
   IF FILE( cPathTxt + "CELERINA.UDL" )
      
      IF !FILE( cPathTxt + "FINALIZA.QDO" )
         WinExec( cRootPath + cPathTxt + "MIGRAQDO.EXE -o" + cRootPath + cPathTxt )
      ENDIF

      WHILE .T.
      
         WHILE !FILE( cPathTxt + "FINALIZA.QDO" ) .OR. FILE( cPathTxt + "ERRO.QDO" )
         ENDDO
             
         IF !FILE( cPathTxt + "ERRO.QDO" )
             
            IF FILE( cPathTxt + "CONTROLE.QDO" )         /* CONTROLE */

               IF ( nTxt_File := FOPEN( cPathTxt + "CONTROLE.QDO", FO_SHARED ) ) > 0
                
                  nTamTxt := FSEEK( nTxt_File, 0, FS_END ) //q Verifica o tamanho do arquivo
                  FSEEK( nTxt_File, 0 )
                
                  WHILE( nCurrent < nTamTxt )
        
                     nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
                     cBufTxt     := FREADSTR( nTxt_File, 4096 )
                     nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) + 1
                     cBufTxt     := SPACE( nBytesTxt )
                     FSEEK( nTxt_File, nFilePosTxt )
                
                     IF FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
                        cTableName := SUBSTR( cBufTxt, AT( "<TABLENAME>", cBufTxt ) +11, AT( "<TABLESIZE>", cBufTxt ) -12 )
                        nRecords   += VAL( SUBSTR( cBufTxt, AT( "<TABLESIZE>", cBufTxt ) +11, AT( "<FILE>", cBufTxt ) - ( AT( "<TABLESIZE>", cBufTxt ) +11 ) ) )
                     ENDIF
                     nCurrent += nBytesTxt
                  ENDDO
                
                  FCLOSE( nTxt_File )
                  EXIT
               ENDIF

            ENDIF

         ENDIF
                
      ENDDO

      IF nRecords > 0
         
         RegProcConv( nRecords )
         
         IF !Migra_QAA( @lEnd, cPathTxt, aCampos )    /* CG_USUARIOS            */
            Return .F.
         Endif
             
         IF !Migra_QAD( @lEnd, cPathTxt, aCampos )     /* CG_UNIDADES            */
            Return .F.
         Endif
             
         IF !Migra_QAC( @lEnd, cPathTxt, aCampos )     /* CG_CARGOS              */
            Return .F.
         Endif
             
         IF !Migra_QDA( @lEnd, cPathTxt, aCampos )     /* DO_TREINAMENTO         */
            Return .F.
         Endif
             
         IF !Migra_QD8( @lEnd, cPathTxt, aCampos )     /* DO_TREUSUARIOS         */
            Return .F.
         Endif

         IF !Migra_QDL( @lEnd, cPathTxt, aCampos )     /* DO_TREUNIDADES         */
            Return .F.
         Endif

         IF !Migra_QDM( @lEnd, cPathTxt, aCampos )     /* DO_TRECARGOS           */
            Return .F.
         Endif

         IF !Migra_QD01( @lEnd, cPathTxt, aCampos )    /* DO_APROVADORES         */
            Return .F.
         Endif

         IF !Migra_QD02( @lEnd, cPathTxt, aCampos )    /* DO_ELABORADORES        */
            Return .F.
         Endif

         IF !Migra_QD03( @lEnd, cPathTxt, aCampos )    /* DO_REVISORES           */
            Return .F.
         Endif

         IF !Migra_QD2( @lEnd, cPathTxt, aCampos )     /* DO_TIPOS_DE_DOCUMENTOS */
            Return .F.
         Endif

         IF !Migra_QD3( @lEnd, cPathTxt, aCampos )     /* DO_ASSUNTOS            */
            Return .F.
         Endif

         IF !Migra_QD4( @lEnd, cPathTxt, aCampos )     /* DO_CRITICAS            */
            Return .F.
         Endif

         IF !Migra_QD6( @lEnd, cPathTxt, aCampos )     /* DO_LOCALIZADORES       */
            Return .F.
         Endif

         IF !Migra_QDB( @lEnd, cPathTxt, aCampos )     /* DO_REFERENCIAS         */
            Return .F.
         Endif

         IF !Migra_QDC( @lEnd, cPathTxt, aCampos )     /* DO_MANUAIS             */
            Return .F.
         Endif

         IF !Migra_QDD( @lEnd, cPathTxt, aCampos )     /* DO_MATRIZ_REPONS       */
            Return .F.
         Endif

         IF !Migra_QDE( @lEnd, cPathTxt, aCampos )     /* DO_IMPRESSAO           */
            Return .F.
         Endif

         IF !Migra_QDH( @lEnd, cPathTxt, aCampos )     /* DO_DOCUMENTOS          */
            Return .F.
         Endif

         IF !Migra_QD1( @lEnd, cPathTxt, aCampos )     /* DO_DISTRIBUICAO        */
            Return .F.
         Endif

         IF !Migra_QDG( @lEnd, cPathTxt, aCampos )     /* DO_DESTINATARIOS       */
            Return .F.
         Endif

         IF !Migra_QDG_PAS( @lEnd, cPathTxt, aCampos  )  /* DO_DOCTOMANUAL      */
            Return .F.
         Endif

         IF !Migra_QDJ( @lEnd, cPathTxt, aCampos )     /* DO_DESTINOS         */
            Return .F.
         Endif

         IF !Migra_QDK( @lEnd, cPathTxt, aCampos )    /* DO_LOCALIZADORES       */
            Return .F.
         Endif
      ENDIF
   ELSE
      MsgStop( STR0005, STR0007 )
   ENDIF
ELSE
   MsgStop( STR0006, STR0007 )
ENDIF

RETURN( NIL )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QAA ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function Migra_QAA( lEnd, cPathTxt, aCampos )

LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea("QAA")
DBSetOrder(1)

If File( cPathTxt + "SRA.QDO" )         /* CG_USUARIOS */
   If (nTxt_File := FOPEN( cPathTxt + "SRA.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QAA" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else

	               IF UPPER(AllTrim(aHeader[nCount][4])) == "QAA_MAT"    .Or. ;
	                  UPPER(AllTrim(aHeader[nCount][4])) == "QAA_CC"     .Or. ;
	                  UPPER(AllTrim(aHeader[nCount][4])) == "QAA_CODFUN" .Or. ;
	                  UPPER(AllTrim(aHeader[nCount][4])) == "QAA_TPRCBT"  
	                  &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                        
	               ELSEIF UPPER(AllTrim(aHeader[nCount][4])) == "QAA_NOME"   .Or. ;
	                      UPPER(AllTrim(aHeader[nCount][4])) == "QAA_APELID" .Or. ;
   	                      UPPER(AllTrim(aHeader[nCount][4])) == "QAA_LOGIN"
	                  &cTCampo := UPPER(LEFT( &cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ))

	               ELSEIF UPPER(AllTrim(aHeader[nCount][4])) == "QAA_STATUS"
	                  &cTCampo := IIF( ALLTRIM(&cTCampo) == "0","1","2")
	               ENDIF
					Endif
            NEXT

            /* Procura duplicidade de Registros */
            IF !QAA->( DBSeek( xFilial( "QAA" ) + M->QAA_MAT ) )
               RecLock( "QAA", .T. )

					Replace QAA->QAA_FILIAL With xFilial( "QAA" )
					Replace QAA->QAA_TPUSR  With "1"
					Replace QAA->QAA_DISTSN With "N"
					Replace QAA->QAA_RECMAI With "2"
					
               FOR nCount := 1 TO LEN( aHeader )
						cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
						&("QAA->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QAA "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QAD ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QAD( lEnd, cPathTxt, aCampos )

LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea("QAD")
DBSetOrder(1)

If File( cPathTxt + "SI3.QDO" )         /* CG_UNIDADES */
   If (nTxt_File := FOPEN( cPathTxt + "SI3.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QAD" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
					cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
					&cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
	               IF UPPER(AllTrim(aHeader[nCount][4])) == "QAD_CUSTO" .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QAD_MAT" 
	                  &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                        
	               ELSEIF UPPER(AllTrim(aHeader[nCount][4])) == "QAD_DESC"
	                  &cTCampo := UPPER(LEFT( &cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ))

	               ELSEIF UPPER(AllTrim(aHeader[nCount][4])) == "QAD_STATUS"
	                  &cTCampo := If(UPPER(ALLTRIM(&cTCampo)) == "INATIVO", "2","1")

	               ENDIF
					Endif
            NEXT

            /* Procura duplicidade de Registros */
            IF !QAD->( DBSeek( xFilial( "QAD" ) + M->QAD_CUSTO ) )
               RecLock( "QAD", .T. )

					Replace QAD->QAD_FILIAL With xFilial( "QAD" )
					Replace QAD->QAD_FILMAT With cFilAnt
					
               FOR nCount := 1 TO LEN( aHeader )
						cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
						&("QAD->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QAD "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QAC ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QAC( lEnd, cPathTxt, aCampos )

LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea("QAC")
DBSetOrder(1)

If File( cPathTxt + "SRJ.QDO" )         /* CG_CARGOS */
   If (nTxt_File := FOPEN( cPathTxt + "SRJ.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QAC" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QAC_FUNCAO"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QAC_DESC"
                     &cTCampo := UPPER(LEFT( &cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ))

                  Endif
               Endif
            NEXT

            /* Procura duplicidade de Registros */
            IF !QAC->( DBSeek( xFilial( "QAC" ) + M->QAC_FUNCAO ) )
               RecLock( "QAC", .T. )

					Replace QAC->QAC_FILIAL With xFilial( "QAC" )
					
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QAC->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QAC "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDA ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDA( lEnd, cPathTxt, aCampos )

LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea("QDA")
DBSetOrder(1)

If File( cPathTxt + "QDA.QDO" )         /* DO_TREINAMENTO */
   If (nTxt_File := FOPEN( cPathTxt + "QDA.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDA" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

               If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
               Else

                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDA_ANO"
                     &cTCampo := STRZERO( IIF( VAL(&cTCampo) > 50, 1900, 2000 ) + VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDA_NUMERO" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDA_MAT1"   .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDA_MAT2"   .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDA_MAT3"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDA_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDA_DOCTO" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDA_LOCAL" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDA_OBS"
                     &cTCampo := UPPER(LEFT( &cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ))

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDA_BAIXA"
                     &cTCampo := IIF( ALLTRIM(&cTCampo) == "0", " ","S")

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDA_DTINIC"
                     M->QDA_HORAI := StrTran(SUBSTR(&cTCampo,12,5),":","")
                     &cTCampo := CTOD(LEFT(&cTCampo,10))

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDA_DTCAD" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDA_DTFEC"
                     &cTCampo := CTOD(LEFT(&cTCampo,10))
  
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDA_DTFIM"
                     M->QDA_HORAF := StrTran(SUBSTR(&cTCampo,12,5),":","")
                     &cTCampo := CTOD(LEFT(&cTCampo,10))
                  Endif
               Endif
            NEXT

            /* Procura duplicidade de Registros */
            IF !QDA->( DBSeek( xFilial( "QDA" ) + M->QDA_DOCTO + M->QDA_RV + M->QDA_ANO + M->QDA_NUMERO ) )
               RecLock( "QDA", .T. )

					Replace QDA->QDA_FILIAL     With xFilial( "QDA" )
               Replace QDA->QDA_FILF1 With cFilAnt
               Replace QDA->QDA_FILF2 With cFilAnt
               Replace QDA->QDA_FILF3 With cFilAnt
               Replace QDA->QDA_HORAI With M->QDA_HORAI
               Replace QDA->QDA_HORAF With M->QDA_HORAF
               
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QDA->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QDA "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD8 ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD8( lEnd, cPathTxt, aCampos )

LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea("QD8")
DBSetOrder(1)

If File( cPathTxt + "QD8.QDO" )         /* DO_TREUSUARIOS */
   If (nTxt_File := FOPEN( cPathTxt + "QD8.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD8" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD8_ANO"
                     &cTCampo := STRZERO( IIF( VAL(&cTCampo) > 50, 1900, 2000 ) + VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD8_NUMERO" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QD8_MAT"    .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QD8_DEPTO"  .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QD8_CARGO"
                         
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD8_SELECAO" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QD8_BAIXA"
                     &cTCampo := IIF( ALLTRIM(&cTCampo) == "1", "S", "N")

                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QD8->( DBSeek( xFilial( "QD8" ) + M->QD8_ANO + M->QD8_NUMERO + cFilAnt + M->QD8_DEPTO + M->QD8_CARGO + M->QD8_MAT ) )
               RecLock( "QD8", .T. )

					Replace QD8->QD8_FILIAL  With xFilial( "QD8" )
               Replace QD8->QD8_TIPO    With "N"
               Replace QD8->QD8_FILDEP  With cFilAnt
               Replace QD8->QD8_FILMAT  With cFilAnt
                               
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QD8->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD8 "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDL ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDL( lEnd, cPathTxt, aCampos )

LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea("QDL")
DBSetOrder(1)

If File( cPathTxt + "QDL.QDO" )         /* DO_TREUNIDADES */
   If (nTxt_File := FOPEN( cPathTxt + "QDL.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDL" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDL_ANO"
                     &cTCampo := STRZERO( IIF( VAL(&cTCampo) > 50, 1900, 2000 ) + VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDL_NUMERO" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDL_DEPTO"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDL_SELECAO"
                     &cTCampo := IIF( ALLTRIM(&cTCampo) == "1", "S", "N")

                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QDL->( DBSeek( xFilial( "QDL" ) + M->QDL_ANO + M->QDL_NUMERO + cFilAnt + M->QDL_DEPTO ) )
               RecLock( "QDL", .T. )

					Replace QDL->QDL_FILIAL  With xFilial( "QDL" )
               Replace QDL->QDL_FILMAT  With cFilAnt
                               
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QDL->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QDL "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDM ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDM( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea("QDM")
DBSetOrder(1)
IF File( cPathTxt + "QDM.QDO" )         /* DO_TRECARGOS */
   If (nTxt_File := FOPEN( cPathTxt + "QDM.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDM" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDM_ANO"
                     &cTCampo := STRZERO( IIF( VAL(&cTCampo) > 50, 1900, 2000 ) + VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDM_NUMERO" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDM_DEPTO"  .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDM_CARGO"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDM_SELECAO"
                     &cTCampo := IIF( ALLTRIM(&cTCampo) == "1", "S", "N")

                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QDM->( DBSeek( xFilial( "QDM" ) + M->QDM_ANO + M->QDM_NUMERO + cFilAnt + M->QDM_DEPTO + M->QDM_CARGO ) )
               RecLock( "QDM", .T. )

					Replace QDM->QDM_FILIAL  With xFilial( "QDM" )
               Replace QDM->QDM_FILMAT  With cFilAnt
                               
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QDM->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QDM "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD01³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD01( lEnd, cPathTxt, aCampos )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo
LOCAL nTamOrd := TamSX3( "QD0_ORDEM" )[1]

QAA->( DBSetOrder(1) )

DBSelectArea( "QD0" )
QD0->( DBSetOrder(2) )

IF FILE( cPathTxt + "QD01.QDO" )         /* DO_APROVADORES */
   IF ( ( nTxt_File := FOPEN( cPathTxt + "QD01.QDO", FO_SHARED ) ) > 0 )

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD0" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            M->QD0_DEPTO := Space(9)

            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD0_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD0_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD0_MAT"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  Endif
               Endif
               
            NEXT

            IF QAA->( DBSeek( cFilAnt + M->QD0_MAT ) )
               M->QD0_DEPTO := QAA->QAA_CC
            ENDIF

            nSequencia := 1
            cSequencia := STRZERO( nSequencia, nTamOrd ,0)
            IF QD0->( DBSeek( xFilial( "QD0" ) + M->QD0_DOCTO + M->QD0_RV + "A" ) )
                WHILE( xFilial( "QD0" )+ M->QD0_DOCTO + M->QD0_RV + "A" == ;
                   QD0->QD0_FILIAL + QD0->QD0_DOCTO + QD0->QD0_RV + QD0->QD0_AUT )
                   cSequencia := STRZERO( ++nSequencia, nTamOrd ,0)
                   QD0->( DBSkip() )
                ENDDO
            ENDIF

            /* Procura duplicidade de Registros */
            IF !QD0->( DBSeek( xFilial( "QD0" ) + M->QD0_DOCTO + M->QD0_RV + "A" + cFilAnt + M->QD0_DEPTO + M->QD0_MAT ) )
               RecLock( "QD0", .T. )

					Replace QD0->QD0_FILIAL  With xFilial( "QD0" )
               Replace QD0->QD0_FILMAT  With cFilAnt
               Replace QD0->QD0_DEPTO   With M->QD0_DEPTO
               Replace QD0->QD0_AUT     With "A"
               Replace QD0->QD0_ORDEM   With cSequencia
               Replace QD0->QD0_TLIM    With 0
                              
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QD0->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD0-A "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD02³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD02( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo
LOCAL nTamOrd := TamSX3( "QD0_ORDEM" )[1]

QAA->( DBSetOrder(1) )

DBSelectArea( "QD0" )
QD0->( DBSetOrder(2) )

IF FILE( cPathTxt + "QD02.QDO" )         /* DO_ELABORADORES */
   IF ( nTxt_File := FOPEN( cPathTxt + "QD02.QDO", FO_SHARED ) ) > 0 

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD0" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            M->QD0_DEPTO := Space(9)

            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD0_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD0_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD0_MAT"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  Endif
               Endif
               
            NEXT

            IF QAA->( DBSeek( cFilAnt + M->QD0_MAT ) )
               M->QD0_DEPTO := QAA->QAA_CC
            ENDIF

            nSequencia := 1
            cSequencia := STRZERO( nSequencia, nTamOrd,0 )
            IF QD0->( DBSeek( xFilial( "QD0" ) + M->QD0_DOCTO + M->QD0_RV + "A" ) )
                WHILE( xFilial( "QD0" )+ M->QD0_DOCTO + M->QD0_RV + "A" == ;
                   QD0->QD0_FILIAL + QD0->QD0_DOCTO + QD0->QD0_RV + QD0->QD0_AUT )
                   cSequencia := STRZERO( ++nSequencia, nTamOrd,0 )
                   QD0->( DBSkip() )
                ENDDO
            ENDIF

            /* Procura duplicidade de Registros */
            IF !QD0->( DBSeek( xFilial( "QD0" ) + M->QD0_DOCTO + M->QD0_RV + "E" + cFilAnt + M->QD0_DEPTO + M->QD0_MAT ) )
               RecLock( "QD0", .T. )

					Replace QD0->QD0_FILIAL  With xFilial( "QD0" )
               Replace QD0->QD0_FILMAT  With cFilAnt
               Replace QD0->QD0_DEPTO   With M->QD0_DEPTO
               Replace QD0->QD0_AUT     With "E"
               Replace QD0->QD0_ORDEM   With cSequencia
               Replace QD0->QD0_TLIM    With 0
                              
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QD0->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD0-E "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD03³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD03( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo
LOCAL nTamOrd := TamSX3( "QD0_ORDEM" )[1]

QAA->( DBSetOrder(1) )

DBSelectArea( "QD0" )
QD0->( DBSetOrder(2) )

IF FILE( cPathTxt + "QD03.QDO" )         /* DO_REVISORES */
   IF ( nTxt_File := FOPEN( cPathTxt + "QD03.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD0" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            M->QD0_DEPTO := Space(9)

            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD0_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD0_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD0_MAT"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  Endif
               Endif
               
            NEXT

            IF QAA->( DBSeek( cFilAnt + M->QD0_MAT ) )
               M->QD0_DEPTO := QAA->QAA_CC
            ENDIF

            nSequencia := 1
            cSequencia := STRZERO( nSequencia, nTamOrd,0 )
            IF QD0->( DBSeek( xFilial( "QD0" ) + M->QD0_DOCTO + M->QD0_RV + "A" ) )
                WHILE( xFilial( "QD0" )+ M->QD0_DOCTO + M->QD0_RV + "A" == ;
                   QD0->QD0_FILIAL + QD0->QD0_DOCTO + QD0->QD0_RV + QD0->QD0_AUT )
                   cSequencia := STRZERO( ++nSequencia, nTamOrd,0 )
                   QD0->( DBSkip() )
                ENDDO
            ENDIF

            /* Procura duplicidade de Registros */
            IF !QD0->( DBSeek( xFilial( "QD0" ) + M->QD0_DOCTO + M->QD0_RV + "R" + cFilAnt + M->QD0_DEPTO + M->QD0_MAT ) )
               RecLock( "QD0", .T. )

					Replace QD0->QD0_FILIAL  With xFilial( "QD0" )
               Replace QD0->QD0_FILMAT  With cFilAnt
               Replace QD0->QD0_DEPTO   With M->QD0_DEPTO
               Replace QD0->QD0_AUT     With "R"
               Replace QD0->QD0_ORDEM   With cSequencia
               Replace QD0->QD0_TLIM    With 0
                              
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QD0->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD0-R "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD2 ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD2( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3

DBSelectArea( "QD2" )
QD2->( DBSetOrder(1) )

IF FILE( cPathTxt + "QD2.QDO" )         /* DO_TIPOS_DE_DOCUMENTOS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QD2.QDO", FO_SHARED ) ) > 0 

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD2" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD2_CODTP" .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QD2_DEPTO"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD2_DESCTP" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QD2_SIGLA"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD2_MODELO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )+".DOT"
                     
                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QD2->( DBSeek( xFilial( "QD2" ) + M->QD2_CODTP ) )
               RecLock( "QD2", .T. )

					Replace QD2->QD2_FILIAL  With xFilial( "QD2" )
					Replace QD2->QD2_FILDEP  With cFilAnt
					Replace QD2->QD2_QDIASV  With 0
										                              
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QD2->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD2 "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD3 ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD3( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3

DBSelectArea( "QD3" )
QD3->( DBSetOrder(1) )

IF FILE( cPathTxt + "QD3.QDO" )         /* DO_ASSUNTOS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QD3.QDO", FO_SHARED ) ) > 0 

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD3" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD3_CODASS"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD3_DESCAS"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )
                     
                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QD3->( DBSeek( xFilial( "QD3" ) + M->QD3_CODASS ) )
               RecLock( "QD3", .T. )

					Replace QD3->QD3_FILIAL  With xFilial( "QD3" )
										                              
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QD3->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD3 "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD4 ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criticas por Documentos                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD4( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL cTexto      := ""
LOCAL cCodQD4     := ""
LOCAL cChave      := ""
LOCAL axtextos    := {}
LOCAL nChr        := 0

DBSelectArea( "QD4" )
QD4->( DBSetOrder(1) )

IF FILE( cPathTxt + "QD4.QDO" )         /* DO_CRITICAS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QD4.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD4" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            M->QD4_DOCTO := Space(16)
            M->QD4_RV    := Space(3)
            M->QD4_CHAVE := " "
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else

                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD4_SEQ"
                     &cTCampo := STRZERO( VAL(&cTCampo), 5 ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD4_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD4_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD4_MAT"
                     &cTCampo := STRZERO( VAL(&cTCampo),aHeader[ nCount ][ pcTAMSX3 ],0 )
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD4_PENDEN"
                      &cTCampo := IIF( ALLTRIM(&cTCampo) == "0", "P", "B" )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD4_TPPEND"
                      &cTCampo := Left(&cTCampo,1) + If( Left(&cTCampo,1) <> "L", "C", "")

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD4_DTINIC"
                     &cTCampo := CTOD(LEFT(&cTCampo,10))

                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QD4->( DBSeek( xFilial( "QD4" ) + M->QD4_DOCTO + M->QD4_RV + M->QD4_SEQ ) )
               RecLock( "QD4", .T. )

					Replace QD4->QD4_FILIAL  With xFilial( "QD4" )
					Replace QD4->QD4_FILMAT  With cFilAnt
               If M->QD4_PENDEN == "B"
                  Replace QD4->QD4_FMATBX With cFilAnt
                  Replace QD4->QD4_MATBX  With M->QD4_MAT
                  Replace QD4->QD4_HRBAIX With "12:00"
                  Replace QD4->QD4_DTBAIX With M->QD4_DTINIC
                  Replace QD4->QD4_DTFIM  With M->QD4_DTINIC
               Endif
               FOR nCount := 1 TO LEN( aHeader )

                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))

                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD4_CHAVE"
                     cTexto    := AllTrim(M->QD4_CHAVE)
                     cCodQD4   := "Doc: " + M->QD4_DOCTO + " Rev: " + M->QD4_RV + " Num: " + M->QD4_SEQ
                     cChave    := QA_CvKey( xFilial( "QD4" ) + cCodQD4, "QD4" )
                     axtextos  := {}
                     nChr      := 0
                     While Len(cTexto) > 0
                        nChr := nChr + 75
                        aadd(axtextos,{INT(nChr/75),Left(cTexto,nChr )})
                        cTexto := Subs(cTexto,nChr+1)
                     Enddo
               
                     QA_GrvTxt( cChave,"CRI     ",1,@axtextos)
                     &cTCampo := cChave
                  Endif
                  

                  &("QD4->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)

               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD4 "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD6 ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD6( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3


DBSelectArea( "QD6" )
QD6->( DBSetOrder(1) )

IF FILE( cPathTxt + "QD6.QDO" )         /* DO_LOCALIZADORES */
   IF ( nTxt_File := FOPEN( cPathTxt + "QD6.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD6" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD6_CHAVE"
                     &cTCampo := UPPER(LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ))

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD6_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD6_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "

                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QD6->( DBSeek( xFilial( "QD6" ) + M->QD6_DOCTO + M->QD6_RV + M->QD6_CHAVE ) )
               RecLock( "QD6", .T. )

					Replace QD6->QD6_FILIAL  With xFilial( "QD6" )
					
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QD6->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD6 "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
   lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDB ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDB( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3


DBSelectArea( "QDB" )
QDB->( DBSetOrder(1) )

IF FILE( cPathTxt + "QDB.QDO" )         /* DO_REFERENCIAS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QDB.QDO", FO_SHARED ) ) > 0 

      /* Elimina Registros */
      DBGoTop()
      WHILE !EOF()
         RecLock( "QDB", .F. )
         DBDelete()
         MSUnlock()
         DBSkip()
      ENDDO

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDB" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDB_DOCTO" .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QDB_DESC"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDB_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "

                  Endif
               Endif
               
            NEXT

            nSequencia := 1
            nTamSX3    := TamSX3( "QDB_SEQ" )[1]
            cSequencia := STRZERO( nSequencia, nTamSX3 )
            IF( QDB->( DBSeek( xFilial( "QDB" ) + M->QDB_DOCTO + M->QDB_RV + cSequencia ) ) )
                 WHILE( xFilial( "QDB" )+ M->QDB_DOCTO + M->QDB_RV == ;
                    QDB->QDB_FILIAL + QDB->QDB_DOCTO + QDB->QDB_RV )
                    cSequencia := STRZERO( ++nSequencia, nTamSX3 )
                    QDB->( DBSkip() )
                 ENDDO
            ENDIF

            RecLock( "QDB", .T. )

            Replace QDB->QDB_FILIAL  With xFilial( "QDB" )
            Replace QDB->QDB_SEQ	    With cSequencia
            Replace QDB->QDB_ORIGEM  With "I"
            Replace QDB->QDB_REVIS   With "N"
            					
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &("QDB->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
            NEXT

            MSUnlock()

            IncProcConv( STR0004 + " QDB "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
   lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDC ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDC( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3

DBSelectArea( "QDC" )
QDC->( DBSetOrder(1) )

IF FILE( cPathTxt + "QDC.QDO" )         /* DO_MANUAIS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QDC.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDC" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
						Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDC_CODMAN" .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QDC_DESC"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDC_CODTP" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDC_CODASS"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QDC->( DBSeek( xFilial( "QDC" ) + M->QDC_CODMAN ) )
               RecLock( "QDC", .T. )

					Replace QDC->QDC_FILIAL  With xFilial( "QDC" )
					
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QDC->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF

            IncProcConv( STR0004 + " QDC "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
   lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDD ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDD( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3

DBSelectArea( "QDD" )
QDD->( DBSetOrder(1) )

IF FILE( cPathTxt + "QDD.QDO" )         /* DO_MATRIZ_REPONS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QDD.QDO", FO_SHARED ) ) > 0

      /* Elimina Registros */
      DBGoTop()
      WHILE !EOF()
         RecLock( "QDD", .F. )
         DBDelete()
         MSUnlock()
         DBSkip()
      ENDDO
		
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDD" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDD_CODTP"
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[ nCount ][ pcHEADER ] )) == "UNID_EL" .Or. ;
                         UPPER(AllTrim(aHeader[ nCount ][ pcHEADER ] )) == "CARG_EL" .Or. ;
                         UPPER(AllTrim(aHeader[ nCount ][ pcHEADER ] )) == "UNID_AP" .Or. ; 
                         UPPER(AllTrim(aHeader[ nCount ][ pcHEADER ] )) == "CARG_AP" 
                     cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][pcHEADER]))
                     &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )
                     &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  Endif
               Endif
               
            NEXT

            /* Adiciona Elaborador */
            If !Empty(M->UNID_EL) .And. !Empty(M->CARG_EL)
	            RecLock( "QDD", .T. )

					Replace QDD->QDD_FILIAL  With xFilial( "QDD" )
					Replace QDD->QDD_CODTP   With M->QDD_CODTP
					Replace QDD->QDD_AUT     With "E"
					Replace QDD->QDD_FILA    With cFilAnt
					Replace QDD->QDD_DEPTOA  With M->UNID_EL
					Replace QDD->QDD_CARGOA  With M->CARG_EL

	            MSUnlock()
            Endif

            /* Adiciona Aprovador */
            If !Empty(M->UNID_AP) .And. !Empty(M->CARG_AP)
	            RecLock( "QDD", .T. )

					Replace QDD->QDD_FILIAL  With xFilial( "QDD" )
					Replace QDD->QDD_CODTP   With M->QDD_CODTP
					Replace QDD->QDD_AUT     With "A"
					Replace QDD->QDD_FILA    With cFilAnt
					Replace QDD->QDD_DEPTOA  With M->UNID_AP
					Replace QDD->QDD_CARGOA  With M->CARG_AP

	            MSUnlock()
            Endif

            IncProcConv( STR0004 + " QDD "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
   lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDE ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDE( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
Local lCisaSync   := ("CISA" $ GetVersao())
Local lDeleta     := .T.
Local nDeleta     :=  1

DBSelectArea( "QDE" )
QDE->( DBSetOrder(1) )

IF FILE( cPathTxt + "QDE.QDO" )         /* DO_IMPRESSAO */
   IF ( nTxt_File := FOPEN( cPathTxt + "QDE.QDO", FO_SHARED ) ) > 0

      /* Elimina Arquivo */
      DbCloseArea()
      lDeleta := .T.
      nDeleta :=  1
		dbSelectArea("SX2")
		dbSeek("QDE")

      cPath   := TRIM(SX2->X2_PATH)
      cSX2QDD := TRIM(SX2->X2_ARQUIVO)
      cArqQDD := RetArq(__cRDD,cPath+cSX2QDD,.T.)

      If !lCisaSync
         #IFNDEF CDX
            While lDeleta
               cNomeInd := RetArq(__cRDD,cPath+cSx2QDD+Str(nDeleta,1),.F.)
               If MsFile(cArqQDD,cNomeInd)
					   MsErase(cNomeInd)
                  nDeleta ++
               Else
                  lDeleta := .F.
               EndIf
            EndDo
		   #ELSE
			   cNomeInd := RetArq(__cRDD,cPath+cSX2QDD,.F.)
			   If File(cNomeInd)
				   MsErase(cNomeInd)
			   EndIf
         #ENDIF
      Endif
      If !lCisaSync
         MsErase(cArqQDD)
         ChkFile("QDE")
		Else
         //--Criar Novo QDD
         ChkFile("QDE")
         dbSelectArea("QDE")
         If Ma280fLock("QDE")
            Zap
            dbClearInd()
            RetIndex("QDE")
            dbReIndex()
         Endif	
      Endif

		dbSelectArea("QDE")

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDE" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else

                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDE_DOCTO" .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QDE_MOTIVO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDE_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2 ,0)+" "
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDE_MATSOL" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDE_MATDES"
	                  &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDE_DATA"
                     &cTCampo := CTOD(LEFT(&cTCampo,10))

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDE_NCOP"
                     &cTCampo := VAL(&cTCampo)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDE_OBSOL" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDE_CONTR"
                     &cTCampo := IIF( ALLTRIM(&cTCampo) == "1", "S", "N" )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDE_TPDIST"
                     &cTCampo := IIF( ALLTRIM(&cTCampo) == "0", "U", "P" )

                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            RecLock( "QDE", .T. )

            Replace QDE->QDE_FILIAL With xFilial( "QDE" )
            Replace QDE->QDE_FILSOL With cFilAnt
            Replace QDE->QDE_FILDES With cFilAnt
            Replace QDE->QDE_TPRCBT With "2"	  // Papel
               
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &("QDE->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
            NEXT

            MSUnlock()

            IncProcConv( STR0004 + " QDE "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
   lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDH ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MIGRA_QDH( <cPathTxt> )                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDH( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nMem_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL cTexto      := ""
LOCAL cChave      := ""
LOCAL axtextos    := {}
Local lChave      := .F.

DBSelectArea( "QDH" )
QDH->( DBSetOrder(1) )

IF FILE( cPathTxt + "QDH.QDO" )         /* DO_DOCUMENTOS */   
   IF ( nTxt_File := FOPEN( cPathTxt + "QDH.QDO", FO_SHARED ) ) > 0
        lRetValue := .T.
     
      IF FILE( cPathTxt + "QDH_MEM.QDO" )
         IF ( nMem_File := FOPEN( cPathTxt + "QDH_MEM.QDO", FO_SHARED ) ) > 0
            lRetValue := .T.
         ELSE
            lRetValue := .F.
         ENDIF
      ENDIF

   ELSE
      lRetValue := .F.
   ENDIF
     
   IF lRetValue

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                      ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDH" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0

                  cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]

                  If "MEMO" $ ALLTRIM(UPPER(aCampos[ nPosCampos ][ paCAMPOS ]))
                     nTamSX3 := 12
                  Else
                     nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
				  Endif
                  AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
			Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            M->QDH_DOCTO := Space(16)
            M->QDH_RV    := Space(3)
            M->QDH_CHAVE := Space(6)
            M->QDH_MEMO1 := " "
            M->QDH_MEMO2 := " "
            M->QDH_MEMO3 := " "
            lChave := .F.
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

			   If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else

                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DOCTO"  .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QDH_TITULO" .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QDH_NOMDOC"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDH_STATUS"
                     &cTCampo := UPPER(LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ))
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDH_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2,0)+" "
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDH_MAT"    .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDH_CODTP"  .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DEPTOD" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DEPTOE" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDH_CODASS"
	                  &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DTCAD"  .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DTVIG"  .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DTFIM"
                         If UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DTCAD"
                            M->QDH_HORCAD := SUBSTR(&cTCampo,12,5)
                         Endif
                     &cTCampo := CTOD(LEFT(&cTCampo,10))

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDH_OBSOL" .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDH_DOCGER"
                     &cTCampo := IIF( ALLTRIM(&cTCampo) == "1", "S", "N" )

                  Endif
               Endif

               If !Empty(M->QDH_DOCTO) .And. !Empty(M->QDH_RV)
                  If !lChave
                     M->QDH_CHAVE := QA_CvKey( xFilial( "QDH" ) + M->QDH_DOCTO + "  RV:" + M->QDH_RV, "QDH", 2 )
                     cChave := M->QDH_CHAVE
                     lChave := .T.
                  Endif
                  
                  If UPPER(AllTrim(aHeader[nCount][pcHEADER])) == "OBJT_DOCTO" .And. Val(M->QDH_MEMO1) > 0
                     WHILE .T.
                        nFilePosMem := FSEEK( nMem_File, 0, FS_RELATIVE )
                        cBufMem     := FREADSTR( nMem_File, 4096 )
                        nBytesMem   := AT( CHR(13)+CHR(10), cBufMem ) +1
                        cBufMem     := SPACE( nBytesMem )
                        FSEEK( nMem_File, nFilePosMem )

                        IF FREAD( nMem_File, @cBufMem, nBytesMem ) == nBytesMem
                           cCodigo        := SUBSTR( cBufMem,  1, 12 )
                           mMemo          := SUBSTR( cBufMem, 13, nBytesMem -12 )

                           IF M->QDH_MEMO1 == cCodigo
                              cTexto := AllTrim(STUFF( mMemo, AT( CHR(13), mMemo ), 2, "" ))
                              axtextos  := {{1,cTexto}}
                              QA_GrvTxt( cChave,"OBJ     ",1,@axtextos)
                              EXIT
                           ENDIF
                        ENDIF
                     ENDDO
                  Endif

                  If UPPER(AllTrim(aHeader[nCount][pcHEADER])) == "MOT_REVISAO" .And. Val(M->QDH_MEMO2) > 0
                     WHILE .T.
                        nFilePosMem := FSEEK( nMem_File, 0, FS_RELATIVE )
                        cBufMem     := FREADSTR( nMem_File, 4096 )
                        nBytesMem   := AT( CHR(13)+CHR(10), cBufMem ) +1
                        cBufMem     := SPACE( nBytesMem )
                        FSEEK( nMem_File, nFilePosMem )

                        IF FREAD( nMem_File, @cBufMem, nBytesMem ) == nBytesMem
                           cCodigo        := SUBSTR( cBufMem,  1, 12 )
                           mMemo          := SUBSTR( cBufMem, 13, nBytesMem -12 )

                           IF M->QDH_MEMO2 == cCodigo
                              cTexto := AllTrim(STUFF( mMemo, AT( CHR(13), mMemo ), 2, "" ))
                              axtextos  := {{1,cTexto}}
                              QA_GrvTxt( cChave,"REV     ",1,@axtextos)
                              EXIT
                           ENDIF
                        ENDIF
                     ENDDO
                  Endif

                  If UPPER(AllTrim(aHeader[nCount][pcHEADER])) == "SUMARIO" .And. Val(M->QDH_MEMO3) > 0
                     WHILE .T.
                        nFilePosMem := FSEEK( nMem_File, 0, FS_RELATIVE )
                        cBufMem     := FREADSTR( nMem_File, 4096 )
                        nBytesMem   := AT( CHR(13)+CHR(10), cBufMem ) +1
                        cBufMem     := SPACE( nBytesMem )
                        FSEEK( nMem_File, nFilePosMem )

                        IF FREAD( nMem_File, @cBufMem, nBytesMem ) == nBytesMem
                           cCodigo        := SUBSTR( cBufMem,  1, 12 )
                           mMemo          := SUBSTR( cBufMem, 13, nBytesMem -12 )

                           IF M->QDH_MEMO3 == cCodigo
                              cTexto := AllTrim(STUFF( mMemo, AT( CHR(13), mMemo ), 2, "" ))
                              axtextos  := {{1,cTexto}}
                              QA_GrvTxt( cChave,"SUM     ",1,@axtextos)
                              EXIT
                           ENDIF
                        ENDIF
                     ENDDO
                  Endif
               Endif
            NEXT

            /* Procura duplicidade de Registros */
            IF !QDH->( DBSeek( xFilial( "QDH" ) + M->QDH_DOCTO + M->QDH_RV ) )
               RecLock( "QDH", .T. )

               Replace QDH->QDH_FILIAL With xFilial( "QDH" )
               Replace QDH->QDH_FILMAT With cFilAnt
               Replace QDH->QDH_DTOIE  With "I"
               Replace QDH->QDH_FILDEP With cFilAnt
               Replace QDH->QDH_FILMAT With cFilAnt
               Replace QDH->QDH_CANCEL With "N"
               Replace QDH->QDH_DTIMPL With M->QDH_DTVIG
               Replace QDH->QDH_HORCAD With M->QDH_HORCAD
               Replace QDH->QDH_CHAVE  With M->QDH_CHAVE
               IF M->QDH_OBSOL == "S"
                  Replace QDH->QDH_DTLIM With M->QDH_DTVIG
               ENDIF
               
               FOR nCount := 1 TO LEN( aHeader )
                  If !("MEMO" $ ALLTRIM(UPPER(aHeader[nCount][4])))
	                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
	                  &("QDH->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
	              Endif
               NEXT
            
               MSUnlock()
            Endif

            IncProcConv( STR0004 + " QDH "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
   lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QD1 ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QD1( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

QDH->(DBSetOrder(1))
QAA->(dbSetOrder(1))

DBSelectArea( "QD1" )
DBSetOrder(7)

IF FILE( cPathTxt + "QD1.QDO" )         /* DO_DISTRIBUICAO */
   IF ( nTxt_File := FOPEN( cPathTxt + "QD1.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QD1" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            M->QD1_LEUDOC := "N"
            M->QD1_CARGO  := Space(4)
            M->QD1_CHAVE  := Space(6)
            
            FOR nCount := 1 TO LEN( aHeader )
					cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
					&cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QD1_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD1_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2,0)+" "
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD1_TPPEND"
                     &cTCampo := UPPER(PADR(LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ),3))

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD1_PENDEN"
                      M->QD1_LEUDOC := &cTCampo
                      &cTCampo := IIF( ALLTRIM( &cTCampo ) == "S", "B", "P" )
                      
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD1_DEPTO"  .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QD1_MAT"
	                  &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD1_DTGERA"
                     M->QD1_HRGERA := SUBSTR(&cTCampo,12,5)
                     &cTCampo := CTOD(LEFT(&cTCampo,10))
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD1_DTBAIX"
                     M->QD1_HRBAIX := SUBSTR(&cTCampo,12,5)
                     &cTCampo := CTOD(LEFT(&cTCampo,10))

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QD1_TPDIST"
                     IF     ALLTRIM(&cTCampo) == "E"  ; &cTCampo:= "1"
                     ELSEIF ALLTRIM(&cTCampo) == "P"  ; &cTCampo:= "2"
                     ELSEIF ALLTRIM(&cTCampo) == "A"  ; &cTCampo:= "3"
                     ELSEIF ALLTRIM(&cTCampo) == "N"  ; &cTCampo:= "4"
                     ENDIF
                    
                  Endif
					Endif
            NEXT

            IF QDH->( DBSeek( xFilial("QDH") + M->QD1_DOCTO + M->QD1_RV ) )
                M->QD1_CHAVE := QDH->QDH_CHAVE
            ENDIF

            IF QAA->( DBSeek( cFilAnt + M->QD1_MAT ) )
               M->QD1_CARGO := QAA->QAA_CODFUN
            ENDIF

            /* Procura duplicidade de Registros */
            IF !QD1->( DBSeek( xFilial( "QD1" ) + M->QD1_DOCTO + M->QD1_RV + M->QD1_DEPTO + cFilAnt + M->QD1_MAT + M->QD1_TPPEND + M->QD1_PENDEN ) )
               QD1->( RecLock( "QD1", .T. ) )

					Replace QD1->QD1_FILIAL With xFilial( "QD1" )
					Replace QD1->QD1_FILMAT With cFilAnt
               Replace QD1->QD1_APROVA With " "
               Replace QD1->QD1_DISTNE With "N"
               Replace QD1->QD1_CHAVE  With M->QD1_CHAVE
               Replace QD1->QD1_HRGERA With M->QD1_HRGERA
               Replace QD1->QD1_HRBAIX With M->QD1_HRBAIX
               Replace QD1->QD1_LEUDOC With M->QD1_LEUDOC
               
               FOR nCount := 1 TO LEN( aHeader )
						cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
						&("QD1->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QD1 "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDG ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDG( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea( "QDG" )
QDG->( DBSetOrder(1) )

IF FILE( cPathTxt + "QDG.QDO" )         /* DO_DESTINATARIOS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QDG.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDG" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            M->QDG_CARGO  := Space(4)
            
            FOR nCount := 1 TO LEN( aHeader )
					cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
					&cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  ElseIf aHeader[ nCount ][ 3 ] == "N"
                     &cTCampo := 0
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDG_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDG_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2,0)+" "
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDG_DEPTO"  .Or. ;
                         UPPER(AllTrim(aHeader[nCount][4])) == "QDG_MAT"
	                  &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDG_NCOP"
	                  &cTCampo := VAL(&cTCampo)

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDG_TPRCBT"
                     &cTCampo := ALLTRIM(&cTCampo)
                     If ALLTRIM(&cTCampo) $ "0"
                        &cTCampo := "4"
                     Endif
	                  
                  Endif
					Endif
            NEXT

            IF QAA->( DBSeek( cFilAnt + M->QDG_MAT ) )
               M->QDG_CARGO := QAA->QAA_CODFUN
            ENDIF

            /* Procura duplicidade de Registros */
            IF !QDG->( DBSeek( xFilial( "QDG" ) + M->QDG_DOCTO + M->QDG_RV + "D" + cFilAnt + M->QDG_DEPTO + M->QDG_MAT ) )
               RecLock( "QDG", .T. )

					Replace QDG->QDG_FILIAL With xFilial( "QDG" )
					Replace QDG->QDG_FILMAT With cFilAnt
               Replace QDG->QDG_TIPO   With "D"
               IF M->QDG_TPRCBT <> "0" .And. M->QDG_TPRCBT <> "4"
	               Replace QDG->QDG_RECEB  With "S"
	            Else
	               Replace QDG->QDG_RECEB  With "N"
	            Endif
	            
               FOR nCount := 1 TO LEN( aHeader )
						cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
						&("QDG->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
               
               /* Procura o Registro no arquivo QDJ */
               DBSelectArea( "QDJ" )
               QDJ->( DBSetOrder(1) )

               IF !QDJ->( DBSeek( xFilial( "QDJ" ) + QDG->QDG_DOCTO + QDG->QDG_RV + QDG->QDG_TIPO + QDG->QDG_FILMAT + QDG->QDG_DEPTO ) )
                  RecLock( "QDJ", .T. )
                  QDJ->QDJ_FILIAL := xFilial( "QDJ" )
                  QDJ->QDJ_DOCTO  := QDG->QDG_DOCTO
                  QDJ->QDJ_RV     := QDG->QDG_RV
                  QDJ->QDJ_FILMAT := QDG->QDG_FILMAT
                  QDJ->QDJ_DEPTO  := QDG->QDG_DEPTO
                  QDJ->QDJ_TIPO   := QDG->QDG_TIPO
                  MSUnlock()
               ENDIF
               DBSelectArea( "QDG" )
               
            ENDIF
            IncProcConv( STR0004 + " QDG "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDG_PAS ³Autor³ Edilson M. Nascimento ³Data³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDG_PAS( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

QDH->( DBSetOrder(1) )
QAA->( DBSetOrder(1) )
QD2->( DBSetOrder(1) )

DBSelectArea( "QDG" )
QDG->( DBSetOrder(2) )

IF FILE( cPathTxt + "QDG_PAS.QDO" )         /* DO_DESTINATARIOS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QDG_PAS.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDG_PAS" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)

            M->QDG_DEPTO  := Space(9)
            
            FOR nCount := 1 TO LEN( aHeader )
					cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
					&cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDG_DOCTO" .Or. ;
                     UPPER(AllTrim(aHeader[nCount][4])) == "QDG_CODMAN"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDG_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2,0)+" "
                     
                  Endif
					Endif
            NEXT

            /* Pega o Codigo do Departamento e Filial */
            IF QDH->( DBSeek( xFilial( "QDH" ) + M->QDG_DOCTO + M->QDG_RV ) )
               IF QD2->( DBSeek( xFilial( "QD2" ) + QDH->QDH_CODTP ) ) 
                  M->QDG_DEPTO := QD2->QD2_DEPTO
               ENDIF
            ENDIF

            /* Procura duplicidade de Registros */
            IF !QDG->( DBSeek( xFilial( "QDG" ) + M->QDG_DOCTO + M->QDG_RV + "P" + cFilAnt + M->QDG_DEPTO + M->QDG_CODMAN ) )
               RecLock( "QDG", .T. )

					Replace QDG->QDG_FILIAL With xFilial( "QDG" )
					Replace QDG->QDG_FILMAT With cFilAnt
               Replace QDG->QDG_TIPO   With "P"
               Replace QDG->QDG_NCOP   With 1
               Replace QDG->QDG_TPRCBT With "2"
               
               FOR nCount := 1 TO LEN( aHeader )
						cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
						&("QDG->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()

               
               /* Procura o Registro no arquivo QDJ */
               DBSelectArea( "QDJ" )
               QDJ->( DBSetOrder(1) )

               IF !QDJ->( DBSeek( xFilial( "QDJ" ) + QDG->QDG_DOCTO + QDG->QDG_RV + QDG->QDG_TIPO + QDG->QDG_FILMAT + QDG->QDG_DEPTO ) )
                  RecLock( "QDJ", .T. )
                  QDJ->QDJ_FILIAL := xFilial( "QDJ" )
                  QDJ->QDJ_DOCTO  := QDG->QDG_DOCTO
                  QDJ->QDJ_RV     := QDG->QDG_RV
                  QDJ->QDJ_FILMAT := QDG->QDG_FILMAT
                  QDJ->QDJ_DEPTO  := QDG->QDG_DEPTO
                  QDJ->QDJ_TIPO   := QDG->QDG_TIPO
                  MSUnlock()
               ENDIF
               DBSelectArea( "QDG" )
               
            ENDIF
            IncProcConv( STR0004 + " QDG_PAS "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDJ ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDJ( lEnd, cPathTxt, aCampos  )

LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3
LOCAL nTamanho := 0
LOCAL nPosI := 1
LOCAL nPosF := 1

DBSelectArea( "QDJ" )
QDJ->( DBSetOrder(1) )

IF FILE( cPathTxt + "QDJ.QDO" )         /* DO_DESTINATARIOS */
   IF ( nTxt_File := FOPEN( cPathTxt + "QDJ.QDO", FO_SHARED ) ) > 0
      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDJ" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            FOR nCount := 1 TO LEN( aHeader )
					cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
					&cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDJ_DOCTO"
                     &cTCampo := LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] )

                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDJ_RV"
                     &cTCampo := STRZERO( VAL(&cTCampo), 2,0)+" "
                     
                  ElseIf UPPER(AllTrim(aHeader[nCount][4])) == "QDJ_DEPTO"
	                  &cTCampo := STRZERO( VAL(&cTCampo), aHeader[ nCount ][ pcTAMSX3 ] ,0)
                     
                  Endif
					Endif
            NEXT

            /* Procura duplicidade de Registros */
            IF !QDJ->( DBSeek( xFilial( "QDJ" ) + M->QDJ_DOCTO + M->QDJ_RV + "D" + cFilAnt + M->QDJ_DEPTO ) )
               QDJ->( RecLock( "QDJ", .T. ) )

					Replace QDJ->QDJ_FILIAL With xFilial( "QDJ" )
					Replace QDJ->QDJ_FILMAT With cFilAnt
					Replace QDJ->QDJ_TIPO   With "D"
					
               FOR nCount := 1 TO LEN( aHeader )
						cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
						&("QDJ->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QDJ "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MIGRA_QDK ³ Autor ³ Edilson M. Nascimento ³ Data ³ 28/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de distribuicoes de Documentos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QDODISTM()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ( Windows )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Migra_QDK( lEnd, cPathTxt, aCampos  )
LOCAL lRetValue   := .T.
LOCAL cBufTxt
LOCAL nTxt_File
LOCAL nCurrent    := 0
LOCAL nCount      := 0
LOCAL nFilePosTxt := 0
LOCAL nTamanho    := 0
LOCAL nPosI       := 1
LOCAL nPosF       := 1
LOCAL nPosCampos
LOCAL nTamTxt  
LOCAL nBytesTxt
LOCAL aHeader     := {}
LOCAL cHeader, nSize, cType, cCampo, nTamSX3

DBSelectArea( "QDK" )

IF FILE( cPathTxt + "QD6.QDO" )         /* DO_LOCALIZADORES */
  IF ( nTxt_File := FOPEN( cPathTxt + "QD6.QDO", FO_SHARED ) ) > 0

      nTamTxt := FSEEK( nTxt_File, 0, FS_END ) // Verifica o tamanho do arquivo
      FSEEK( nTxt_File, 0 )
      nTamanho := 0
      nPosI := 1
      nPosF := 1
      While ( nCurrent < nTamTxt )

         nFilePosTxt := FSEEK( nTxt_File, 0, FS_RELATIVE )
         cBufTxt     := FREADSTR( nTxt_File, 4096 )
         nBytesTxt   := AT( CHR(13)+CHR(10), cBufTxt ) +1
         cBufTxt     := SPACE( nBytesTxt )
         FSEEK( nTxt_File, nFilePosTxt )

         If FREAD( nTxt_File, @cBufTxt, nBytesTxt ) == nBytesTxt
            If "<HEADER>" $ cBufTxt
               cHeader := SUBSTR( cBufTxt, AT( "<HEADER>", cBufTxt ) +8, AT( "<SIZE>", cBufTxt ) -9 )
               nSize   := VAL( SUBSTR( cBufTxt, AT( "<SIZE>", cBufTxt ) +6, AT( "<TYPE>", cBufTxt ) - ( AT( "<SIZE>", cBufTxt ) +6 ) ) )
               cType   := SUBSTR( cBufTxt, AT( "<TYPE>", cBufTxt ) +6, 1 )
               nPosF := (nPosI+nSize)-1
               If ( nPosCampos := ;
                   ASCAN( aCampos, { |xItem| xItem[ paALIAS  ] == "QDK" .AND. ;
                                              UPPER( xItem[ paTABELA ] ) == UPPER( cHeader ) } ) ) != 0
                   cCampo  := aCampos[ nPosCampos ][ paCAMPOS ]
                   nTamSX3 := TamSX3( aCampos[ nPosCampos ][ paCAMPOS ] )[1]
                   AADD( aHeader, { cHeader, nSize, cType, cCampo, nTamSX3,nPosI} )
               Endif
               nPosI := nPosF+1
				Else
               nTamanho := nBytesTxt
               FSEEK( nTxt_File, nFilePosTxt )
               Exit
            Endif
         Endif
         nCurrent += nBytesTxt            
      Enddo

      WHILE( nCurrent < nTamTxt )
         cBufTxt := SPACE( nTamanho )

         IF FREAD( nTxt_File, @cBufTxt, nTamanho ) == nTamanho
            cBufTxt := SubStr(cBufTxt,1,Len(cBufTxt)-2)
            M->QD4_DOCTO := Space(16)
            M->QD4_RV    := Space(3)
            M->QD4_CHAVE := " "
            
            FOR nCount := 1 TO LEN( aHeader )
               cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
               &cTCampo := SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] )

					If Empty(SUBSTR( cBufTxt,aHeader[ nCount ][ 6 ] , aHeader[ nCount ][ pcSIZE ] ))
                  If aHeader[ nCount ][ 3 ] == "D"
                     &cTCampo := CTOD("  /  /  ")
                  Endif
					Else
                  If UPPER(AllTrim(aHeader[nCount][4])) == "QDK_CHAVE"
                     &cTCampo := UPPER(LEFT(&cTCampo, aHeader[ nCount ][ pcTAMSX3 ] ))
                  Endif
               Endif
               
            NEXT

            /* Procura duplicidade de Registros */
            IF !QDK->( DBSeek( xFilial( "QDK" ) + M->QDK_CHAVE ) )
               RecLock( "QDK", .T. )

					Replace QDK->QDK_FILIAL  With xFilial( "QDK" )
               FOR nCount := 1 TO LEN( aHeader )
                  cTCampo := "M->"+UPPER(AllTrim(aHeader[nCount][4]))
                  &("QDK->"+UPPER(AllTrim(aHeader[nCount][4]))+" := "+cTCampo)
               NEXT

               MSUnlock()
            ENDIF
            IncProcConv( STR0004 + " QDK "+Str(INT((nCurrent*100)/nTamTxt),3)+"%" )
         ENDIF

         IF lEnd
            nCurrent  := nTamTxt
            lRetValue := .F.
         ELSE
            nCurrent += nBytesTxt
         ENDIF
      ENDDO

      FCLOSE( nTxt_File )
   ENDIF
ELSE
  lRetValue := .T.
ENDIF

RETURN( lRetValue )
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ProcessaDoc³Autor ³ Edilson M. Nascimento ³ Data ³ 21/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ProcessaDoc( bAction, cTitle ,cMsg )

LOCAL oDlg
LOCAL oBtnCancelar  
LOCAL nVal         := 0
Local cPathTxt     := ""

PRIVATE lEnd       := .F.  
PRIVATE nAtual

DEFAULT bAction    := { || nil }
DEFAULT cMsg       := OemToAnsi( STR0004 ) // "Processando"
DEFAULT cTitle     := OemToAnsi( STR0001 ) // "Aguarde..."

cPathTxt := GetPvProfString( GetEnvServer(), "StartPath", "ERROR", GetADV97() )
cPathTxt += IIF( RIGHT(cPathTxt,1) != "\", "\", "" )

DEFINE MSDIALOG oDlg FROM 000,000 TO 095,310 TITLE OemToAnsi( cTitle ) STYLE DS_MODALFRAME STATUS PIXEL

DEFINE SBUTTON oBtnCancelar FROM 028,118 TYPE 2 ENABLE OF oDlg PIXEL;
               ACTION (lEnd:=.T.,MSFCREATE(cPathTxt+"CANCELA.QDO"),oDlg:End())

@ 005,020 SAY oNome VAR OemToAnsi( cMsg ) FONT oDlg:oFont SIZE 140,010 OF oDlg PIXEL

@ 015,003 METER oMeter VAR nVal SIZE 150,010 TOTAL 10 OF oDlg PIXEL

oDlg:bStart:={ || CursorWait(),Eval( bAction, @lEnd ),lEnd:=.t.,CursorArrow(),oDlg:End() }

ACTIVATE DIALOG oDlg VALID lEnd CENTERED

RETURN( NIL )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³RegProcDoc ³Autor ³ Edilson M. Nascimento ³ Data ³ 21/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION RegProcConv( nTotal )

oMeter:nTotal := nTotal
nAtual        := 0

RETURN( NIL )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³IncProcDoc ³Autor ³ Edilson M. Nascimento ³ Data ³ 21/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION IncProcConv( cMsg )

oMeter:Set( ++nAtual )
oNome:SetText( OemToAnsi( cMsg ) )
SysRefresh()

RETURN( NIL )