cd "$HOME/Library/CloudStorage/OneDrive-Pessoal/Aplicativos_Shiny/app_estudo_juventude_bronzeada/app_estudo_juventude_bronzeada_exp"
Rscript -e 'r <- try(parse("app.R")); cat(if (inherits(r,"try-error")) "PARSE_ERRO\n" else "PARSE_OK\n")' > ../_chk.log 2>&1
Rscript -e 'try(shiny::runApp(".", port=7799, launch.browser=FALSE))' > ../_chk2.log 2>&1 &
sleep 25; kill %1 2>/dev/null; pkill -f "port=7799" 2>/dev/null
echo FIM >> ../_chk.log
