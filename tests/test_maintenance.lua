package.path="./tests/?.lua;"..package.path
local M=require("mock_wow");M.install();M.installLDB()
local beginCalls, stopCallback, stopFails = 0, nil, true
DBM = { ReleaseRevision = 20261026000000,
  RegisterCallback = function(_, event, callback)
    if event == "DBM_TimerStop" then
      if stopFails then error("temporary failure") end
      stopCallback = callback
    else
      beginCalls = beginCalls + 1
    end
  end }

local ns=M.loadAddon(".","BRBoss");local B=ns.BRB
M.check(not B.dbmHooked, "never claim DBM fully hooked if stop callback fails")
stopFails = false
M.fire("ADDON_LOADED", "DBM-Core")
M.check(B.dbmHooked and stopCallback and beginCalls == 1, "retry only the missing stop hook")

B.db.throttle=0
B.Track("break",10,"BigWigs",nil,"Kenny")
M.ignored={Griefer=true}
B.Track("break",0,"BigWigs",nil,"Griefer")
M.check(#B.Pending()==1,"ignored sender cannot cancel tracked break")
B.Cancel("break")
B.Track("break",10,"BigWigs",nil,"Kenny")
B.db.breakQuote=false
M.advance(11)
M.check(#M.sounds==0,"disabling break quote suppresses already pending timer")
B.db.breakQuote=true
B.Track("break",10,"BigWigs",nil,"Kenny")
M.advance(1)
B.Track("break",10,"BigWigs",nil,"Kenny")
M.check(B.Pending()[1].endsAt==GetTime()+10,"same-source restart adjusts end time even within cross-host dedupe window")
M.done("BRBoss maintenance")
