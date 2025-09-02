function ,health_check --description 'Health check'
  echo "Health check"
  echo

  set --function PASSED 0
  set --function FAILED 0

  set --function PROGRAMS cat bat less curl wget git jj rg fd sd fzf zoxide vim nvim mise uv task yazi yadm starship

  for i in $PROGRAMS;
    if type -q "$i"
      set_color green;
      echo "[*] Program '$i' installed"
      set_color normal;
      set --function PASSED $(math $PASSED + 1)
    else
      set_color red;
      echo "[!] Program '$i' missing"
      set_color normal;
      set --function FAILED $(math $FAILED + 1)
    end
  end

  echo
  set_color green;
  echo "passed: $PASSED"
  set_color red;
  echo "failed: $FAILED"
  set_color normal;

  if test $FAILED -gt 0
    return 1
  end
end
