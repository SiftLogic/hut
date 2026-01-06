-module(hut).

-export([log/5]).

-include("hut.hrl").

log("sasl", info, Fmt, Args, Opts) ->
  logger:info(#{msg => ?__fmt(Fmt, Args), options => Opts});
log("sasl", warning, Fmt, Args, Opts) ->
  logger:warning(#{msg => ?__fmt(Fmt, Args), options => Opts});
log("sasl", error, Fmt, Args, Opts) ->
  logger:error(#{msg => ?__fmt(Fmt, Args), options => Opts});
log("sasl", Level, Fmt, Args, Opts) when Level =:= debug; Level =:= notice ->
  logger:info(#{sublevel => Level, msg => ?__fmt(Fmt, Args), options => Opts});
log("sasl", Level, Fmt, Args, Opts) when Level =:= critical; Level =:= alert; Level =:= emergency ->
  logger:error(#{sublevel => Level, msg => ?__fmt(Fmt, Args), options => Opts});
log("sasl", _Level, _Fmt, _Args, _Opts) ->
  ok.
