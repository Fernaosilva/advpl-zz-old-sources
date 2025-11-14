#Include "Protheus.ch"

Template Function MT140CPO()

Local aCpos := {"D1_ENDER"}

If HasTemplate("COL")

	// Executa template function que declara todas as variaveis publicas.
	T_MT103NFE()

EndIf

Return(aCpos)