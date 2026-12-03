# arfonOS: системные конфиги дистрибутива имеют приоритет над /etc/xdg,
# но пользовательские (~/.config) по-прежнему важнее всего.
case ":${XDG_CONFIG_DIRS:-/etc/xdg}:" in
  *:/usr/share/arfonos/xdg:*) ;;
  *) export XDG_CONFIG_DIRS="/usr/share/arfonos/xdg:${XDG_CONFIG_DIRS:-/etc/xdg}" ;;
esac
