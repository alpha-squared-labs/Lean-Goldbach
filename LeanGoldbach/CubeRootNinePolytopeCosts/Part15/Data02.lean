/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow129, coordinateRow135, coordinateRow125, coordinateRow136, coordinateRow97, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow130, coordinateRow125, coordinateRow131, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow132, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow133, coordinateRow125, coordinateRow134, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow137, coordinateRow138, coordinateRow91, coordinateRow125, coordinateRow136, coordinateRow97, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow107, coordinateRow83, coordinateRow66, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow137, coordinateRow108, coordinateRow140, coordinateRow110, coordinateRow125, coordinateRow131, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow107, coordinateRow83, coordinateRow66, coordinateRow132, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow137, coordinateRow108, coordinateRow140, ![(mkRat (-4573) 13), (mkRat (-4573) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13)], coordinateRow125, coordinateRow134, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow107, coordinateRow66, ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 13 100), (mkRat 13 100), (mkRat 43 200), (mkRat 13 50)], coordinateRow132, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow137, coordinateRow108, ![0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0, 0], coordinateRow125, coordinateRow141, ![0, 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0], coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow114, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow114, coordinateRow75, coordinateRow80, coordinateRow81, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow115, coordinateRow85, coordinateRow75, coordinateRow86, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow87],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow115, coordinateRow88, coordinateRow75, coordinateRow89, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow87],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow116, coordinateRow75, coordinateRow92, coordinateRow93, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow94, coordinateRow87],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow116, coordinateRow75, coordinateRow95, coordinateRow96, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow117, coordinateRow87],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow146, coordinateRow75, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow117, coordinateRow94, coordinateRow87],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow146, coordinateRow75, coordinateRow95, coordinateRow121, coordinateRow123, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow66, coordinateRow117, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow146, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow97, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow147, coordinateRow115, coordinateRow130, coordinateRow125, coordinateRow131, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow132, coordinateRow124],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow147, coordinateRow115, coordinateRow133, coordinateRow125, coordinateRow134, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow143, coordinateRow144, coordinateRow147, coordinateRow135, coordinateRow125, coordinateRow136, coordinateRow97, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow143, coordinateRow149, coordinateRow150, coordinateRow145, coordinateRow75, coordinateRow119, coordinateRow77, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow143, coordinateRow149, coordinateRow150, coordinateRow145, coordinateRow75, coordinateRow151, coordinateRow81, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow117],
       ![coordinateRow70, coordinateRow143, coordinateRow149, coordinateRow150, ![0, 0, 0, 0, (mkRat 1600 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0], coordinateRow75, coordinateRow119, coordinateRow152, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow111, coordinateRow154, coordinateRow66, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow143, coordinateRow149, coordinateRow155, coordinateRow145, coordinateRow156, coordinateRow75, coordinateRow157, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow117, coordinateRow87],
       ![coordinateRow70, coordinateRow143, coordinateRow158, coordinateRow159, coordinateRow75, coordinateRow119, ![0, (mkRat (-4000) 13), (mkRat 4000 13), 0, (mkRat 4000 13), 0, (mkRat 4000 13), (mkRat (-4000) 13), 0], coordinateRow160, ![0, 0, 0, 0, (mkRat (-3600) 13), 0, (mkRat (-3600) 13), (mkRat 3600 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow66, coordinateRow67, coordinateRow117, coordinateRow94, coordinateRow87],
       ![coordinateRow70, coordinateRow143, coordinateRow158, coordinateRow159, coordinateRow75, ![(mkRat (-3000) 13), 0, (mkRat 3000 13), 0, (mkRat 3000 13), 0, (mkRat 3000 13), (mkRat (-3000) 13), 0], coordinateRow160, ![0, 200, -200, 0, -200, 0, -200, 200, 0], coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow66, coordinateRow117, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow143, coordinateRow158, coordinateRow159, ![(mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 1048 13)], ![(mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 2979 13), (mkRat (-2421) 13), (mkRat (-621) 13)], coordinateRow127, coordinateRow97, ![(mkRat 3000 13), 0, (mkRat (-3000) 13), 0, (mkRat (-3000) 13), 0, (mkRat (-3000) 13), (mkRat 3000 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow161, coordinateRow66, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow143, coordinateRow158, ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13)], ![(mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-2648) 13), (mkRat 2152 13), (mkRat 552 13)], ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat 1600 13)], coordinateRow127, coordinateRow97, ![(mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow142, coordinateRow148, coordinateRow161, coordinateRow117, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow143, coordinateRow158, ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)], ![(mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13)], ![0, 0, 0, 0, 0, (mkRat 1800 13), (mkRat 1800 13), 0, (mkRat (-1800) 13)], coordinateRow127, coordinateRow97, ![(mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow150, coordinateRow163, coordinateRow164, coordinateRow75, coordinateRow119, coordinateRow77, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow150, coordinateRow163, coordinateRow164, coordinateRow75, coordinateRow151, coordinateRow81, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow117],
       ![coordinateRow70, coordinateRow162, coordinateRow150, coordinateRow163, coordinateRow118, coordinateRow75, coordinateRow119, coordinateRow152, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow66, coordinateRow67, coordinateRow98, coordinateRow99, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow150, coordinateRow72, coordinateRow75, coordinateRow151, coordinateRow101, coordinateRow102, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow66, coordinateRow67, coordinateRow98, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow150, coordinateRow72, coordinateRow75, coordinateRow151, coordinateRow104, coordinateRow105, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow99, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow150, coordinateRow72, coordinateRow75, coordinateRow119, coordinateRow77, coordinateRow106, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow165, coordinateRow66, coordinateRow98, coordinateRow99, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow155, coordinateRow72, coordinateRow166, coordinateRow75, coordinateRow127, coordinateRow102, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow165, coordinateRow66, coordinateRow98, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow155, coordinateRow72, coordinateRow166, coordinateRow75, ![-200, 0, 200, 0, 0, 200, -200, 0, 0], coordinateRow105, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow165, coordinateRow154, coordinateRow66, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow155, coordinateRow72, ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13)], ![(mkRat 1800 13), 0, (mkRat (-1800) 13), 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0], coordinateRow75, coordinateRow157, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow148, coordinateRow63, coordinateRow111, coordinateRow154, coordinateRow66, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow162, coordinateRow155, coordinateRow163, coordinateRow164, coordinateRow156, coordinateRow75, coordinateRow157, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188],
       ![coordinateRow189, coordinateRow127, coordinateRow39, coordinateRow190, coordinateRow10, coordinateRow191, ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2)], ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 1324 3), -92, -92, -92, -92], coordinateRow192], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 57 500), (mkRat 117 1000), (mkRat 31 200), (mkRat 231 1000), (mkRat 231 1000)], coordinateRow188],
       ![coordinateRow189, coordinateRow127, coordinateRow39, coordinateRow190, coordinateRow10, coordinateRow191, coordinateRow53, ![(mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-655) 3), 115, (mkRat (-1655) 3), 115, 115, 115, 115], ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow193, coordinateRow187, coordinateRow188],
       ![coordinateRow189, coordinateRow127, coordinateRow39, ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, 0, 0, (mkRat 1100 3)], coordinateRow10, coordinateRow191, ![(mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, (mkRat 1655 3), -115, -115, (mkRat 655 3), (mkRat (-1345) 3)], coordinateRow52, coordinateRow192], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow184, coordinateRow185, coordinateRow193, coordinateRow194, coordinateRow187, coordinateRow188],
       ![coordinateRow189, coordinateRow127, ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6)], coordinateRow10, coordinateRow191, coordinateRow195, ![200, 200, 200, 0, 200, 0, 0, 0, -200], coordinateRow52, coordinateRow192], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 31 200), (mkRat 183 800), (mkRat 183 800)], coordinateRow184, coordinateRow185, coordinateRow193, coordinateRow194, coordinateRow187, coordinateRow188],
       ![![93, 93, -207, -207, -207, -207, 93, 93, 93], coordinateRow127, ![92, 92, 92, 92, (mkRat 1076 3), 92, 92, (mkRat (-524) 3), (mkRat (-524) 3)], coordinateRow10, coordinateRow191, coordinateRow195, ![131, 131, 131, -69, -69, -69, -69, 131, -69], coordinateRow52, coordinateRow192], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204],
       ![coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, ![0, (mkRat (-1400) 3), 0, (mkRat (-1400) 3), (mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, (mkRat 1400 3)], ![0, 0, (mkRat 1300 3), (mkRat 1300 3), (mkRat 1300 3), (mkRat 1300 3), 0, 0, (mkRat (-1300) 3)], coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 163 600)], coordinateRow204],
       ![coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, ![0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0], ![0, 0, -300, -300, -300, -300, 0, 0, 300], ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow212, coordinateRow203, coordinateRow204],
       ![coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, ![0, -400, -400, 0, -400, -400, 0, 0, 400], ![0, (mkRat 1100 3), 0, (mkRat 1100 3), (mkRat 1100 3), (mkRat 1100 3), 0, 0, (mkRat (-1100) 3)], coordinateRow13, coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow213, coordinateRow212, coordinateRow203, coordinateRow204],
       ![coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow208, ![0, (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, 0, (mkRat 1000 3)], ![0, 300, 300, 0, 300, 300, 0, 0, -300], coordinateRow214, coordinateRow13, coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow215, coordinateRow213, coordinateRow212, coordinateRow203, coordinateRow204],
       ![coordinateRow205, coordinateRow206, coordinateRow207, ![0, -300, -300, -300, 0, -300, -300, 300, 300], ![0, (mkRat 800 3), (mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), 0, 0, (mkRat (-800) 3)], coordinateRow216, coordinateRow214, coordinateRow13, coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow217, coordinateRow215, coordinateRow213, coordinateRow212, coordinateRow203, coordinateRow204],
       ![coordinateRow205, coordinateRow206, ![(mkRat 524 3), -92, -92, -92, -92, (mkRat (-1076) 3), -92, (mkRat 524 3), (mkRat 524 3)], ![0, (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), 0, (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), (mkRat (-700) 3)], coordinateRow218, coordinateRow216, coordinateRow214, coordinateRow13, coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow196, coordinateRow197, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 47 300), (mkRat 23 120), (mkRat 23 120), (mkRat 161 600)], coordinateRow217, coordinateRow215, coordinateRow213, coordinateRow212, coordinateRow203, coordinateRow204],
       ![![(mkRat 310 3), -230, -230, -230, -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3)], coordinateRow206, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)], ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)], coordinateRow218, coordinateRow216, coordinateRow214, coordinateRow13, coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 750), (mkRat 917 3000)], coordinateRow226],
       ![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13)], ![(mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)], ![(mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow233, coordinateRow226],
       ![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, ![(mkRat (-1800) 13), 0, (mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat 1800 13), 0, 0], ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow234, coordinateRow233, coordinateRow226],
       ![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, ![-200, -200, 0, -200, -200, 0, 200, 0, 0], ![(mkRat 2400 13), 0, (mkRat 2400 13), (mkRat 2400 13), (mkRat 2400 13), 0, (mkRat (-2400) 13), 0, 0], coordinateRow235, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow236, coordinateRow234, coordinateRow233, coordinateRow226],
       ![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, ![(mkRat (-2200) 13), (mkRat (-2200) 13), (mkRat (-2200) 13), 0, (mkRat (-2200) 13), 0, (mkRat 2200 13), 0, 0], ![(mkRat 2000 13), (mkRat 2000 13), 0, (mkRat 2000 13), (mkRat 2000 13), 0, (mkRat (-2000) 13), 0, 0], coordinateRow237, coordinateRow235, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow238, coordinateRow236, coordinateRow234, coordinateRow233, coordinateRow226],
       ![coordinateRow227, coordinateRow228, coordinateRow229, ![(mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), 0, 0, (mkRat 1800 13), 0, 0], ![(mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0], coordinateRow239, coordinateRow237, coordinateRow235, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow240, coordinateRow238, coordinateRow236, coordinateRow234, coordinateRow233, coordinateRow226],
       ![coordinateRow227, coordinateRow228, ![(mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, (mkRat 1600 13), 0], ![(mkRat 1400 13), (mkRat 1400 13), (mkRat 1400 13), (mkRat 1400 13), 0, 0, (mkRat (-1400) 13), 0, 0], coordinateRow241, coordinateRow239, coordinateRow237, coordinateRow235, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow219, coordinateRow220, ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 69 400), (mkRat 69 400), (mkRat 359 1200)], coordinateRow240, coordinateRow238, coordinateRow236, coordinateRow234, coordinateRow233, coordinateRow226],
       ![coordinateRow227, ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13)], ![(mkRat 1200 13), (mkRat 1200 13), (mkRat 1200 13), (mkRat 1200 13), 0, 0, 0, (mkRat (-1200) 13), 0], ![0, 0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0], coordinateRow241, coordinateRow239, coordinateRow237, coordinateRow235, coordinateRow157], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 15, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(13, 3)], [(2, (mkRat 2000 3))], [(14, (mkRat 7 3))], [(4, (mkRat 800 3))]]
/-- At leaf 1 of the 9-atom cover, part 15, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(13, 3)], [(15, (mkRat 10 3))], [(14, (mkRat 11 3))], [(12, (mkRat 8 3))]]
/-- At leaf 2 of the 9-atom cover, part 15, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(11, 300)], [(15, (mkRat 10 3))], [(2, (mkRat 2200 3))], [(12, (mkRat 8 3))]]
/-- At leaf 3 of the 9-atom cover, part 15, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(0, (mkRat 1300 3))], [(2, (mkRat 2000 3))], [(3, (mkRat 1400 3))], [(14, 6)], [(4, (mkRat 1900 3))]]
/-- At leaf 4 of the 9-atom cover, part 15, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(0, (mkRat 1300 3))], [(2, (mkRat 2000 3))], [(15, (mkRat 700 3))], [(14, (mkRat 8 3))], [(13, (mkRat 19 3))]]
/-- At leaf 5 of the 9-atom cover, part 15, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(0, (mkRat 1300 3))], [(11, (mkRat 1000 3))], [(15, (mkRat 1100 3))], [(3, (mkRat 1600 3))], [(13, (mkRat 19 3))]]
/-- At leaf 6 of the 9-atom cover, part 15, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(3, 300)], [(13, (mkRat 10 3))], [(14, (mkRat 5 2))], [(4, (mkRat 1600 3))]]
/-- At leaf 7 of the 9-atom cover, part 15, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(3, 300)], [(15, (mkRat 5 3))], [(14, (mkRat 11 6))], [(12, (mkRat 8 3))]]
/-- At leaf 8 of the 9-atom cover, part 15, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(11, 300)], [(15, (mkRat 5 3))], [(13, (mkRat 11 3))], [(12, (mkRat 8 3))]]
/-- At leaf 9 of the 9-atom cover, part 15, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 800 3))], [(10, 300)], [(5, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(3, 300)], [(14, (mkRat 5 2))], [(4, (mkRat 1600 3))], [(13, (mkRat 17 6))]]
/-- At leaf 10 of the 9-atom cover, part 15, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 800 3))], [(10, 300)], [(5, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(11, 300)], [(14, (mkRat 5 3))], [(15, (mkRat 8 3))], [(13, (mkRat 17 6))]]
/-- At leaf 11 of the 9-atom cover, part 15, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 800 3))], [(10, 300)], [(5, (mkRat 700 3))], [(8, (mkRat 700 3))], [(6, (mkRat 1300 3))], [(11, 300)], [(4, (mkRat 1000 3))], [(15, (mkRat 11 6))], [(2, (mkRat 1700 3))]]
/-- At leaf 12 of the 9-atom cover, part 15, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(13, (mkRat 700 3))], [(11, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(14, (mkRat 10 3))], [(2, (mkRat 2200 3))], [(15, (mkRat 8 3))]]
/-- At leaf 13 of the 9-atom cover, part 15, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(13, (mkRat 700 3))], [(11, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(3, (mkRat 1000 3))], [(12, (mkRat 11 3))], [(15, (mkRat 8 3))]]
/-- At leaf 14 of the 9-atom cover, part 15, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 800 3))], [(10, 300)], [(1, (mkRat 700 3))], [(13, (mkRat 700 3))], [(11, (mkRat 800 3))], [(0, (mkRat 1300 3))], [(2, (mkRat 2200 3))], [(3, (mkRat 1600 3))], [(14, (mkRat 19 3))]]
/-- At leaf 15 of the 9-atom cover, part 15, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(7, (mkRat 800 3))], [(13, 300)], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(14, (mkRat 10 3))], [(2, (mkRat 2200 3))], [(15, (mkRat 8 3))]]
/-- At leaf 16 of the 9-atom cover, part 15, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(7, (mkRat 800 3))], [(13, 300)], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(3, (mkRat 1000 3))], [(12, (mkRat 11 3))], [(15, (mkRat 8 3))]]
/-- At leaf 17 of the 9-atom cover, part 15, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(7, (mkRat 800 3))], [(13, 300)], [(10, 300)], [(1, (mkRat 700 3))], [(8, (mkRat 800 3))], [(0, (mkRat 1300 3))], [(2, (mkRat 2200 3))], [(3, (mkRat 1600 3))], [(14, (mkRat 19 3))]]
/-- At leaf 18 of the 9-atom cover, part 15, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 800 3))], [(10, 300)], [(5, (mkRat 700 3))], [(13, (mkRat 700 3))], [(11, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(3, (mkRat 1000 3))], [(14, (mkRat 8 3))], [(12, (mkRat 17 6))]]
/-- At leaf 19 of the 9-atom cover, part 15, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 800 3))], [(10, 300)], [(5, (mkRat 700 3))], [(13, (mkRat 700 3))], [(11, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(15, (mkRat 1000 3))], [(14, (mkRat 11 6))], [(2, (mkRat 1700 3))]]
/-- At leaf 20 of the 9-atom cover, part 15, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 800 3))], [(10, 300)], [(5, (mkRat 700 3))], [(13, (mkRat 700 3))], [(4, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(15, 300)], [(3, (mkRat 1100 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 21 of the 9-atom cover, part 15, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(7, (mkRat 800 3))], [(13, 300)], [(10, 300)], [(5, (mkRat 700 3))], [(8, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(3, (mkRat 1000 3))], [(15, (mkRat 8 3))], [(12, (mkRat 17 6))]]
/-- At leaf 22 of the 9-atom cover, part 15, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(7, (mkRat 800 3))], [(13, 300)], [(10, 300)], [(5, (mkRat 700 3))], [(8, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(14, (mkRat 1000 3))], [(15, (mkRat 11 6))], [(2, (mkRat 1700 3))]]
/-- At leaf 23 of the 9-atom cover, part 15, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(7, (mkRat 800 3))], [(13, 300)], [(10, 300)], [(5, (mkRat 700 3))], [(15, (mkRat 800 3))], [(6, (mkRat 1300 3))], [(14, 300)], [(3, (mkRat 1100 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 24 of the 9-atom cover, part 15, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(7, (mkRat 800 3))], [(4, 300)], [(10, 300)], [(5, (mkRat 700 3))], [(15, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(8, 300)], [(3, (mkRat 1100 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 25 of the 9-atom cover, part 15, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(16, (mkRat 11 13))], [(17, (mkRat 12 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 3000 13))], [(13, (mkRat 20 13))], [(12, (mkRat 19 13))]]
/-- At leaf 26 of the 9-atom cover, part 15, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(15, (mkRat 2200 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 3000 13))], [(13, (mkRat 20 13))], [(17, (mkRat 18 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 27 of the 9-atom cover, part 15, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(17, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(15, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 3000 13))], [(13, (mkRat 20 13))], [(12, (mkRat 19 13))]]
/-- At leaf 28 of the 9-atom cover, part 15, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(17, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(15, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 3000 13))], [(13, (mkRat 20 13))], [(12, (mkRat 19 13))]]
/-- At leaf 29 of the 9-atom cover, part 15, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(17, (mkRat 1400 13))], [(15, (mkRat 2000 13))], [(1, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(13, (mkRat 20 13))], [(12, (mkRat 19 13))]]
/-- At leaf 30 of the 9-atom cover, part 15, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(15, (mkRat 2000 13))], [(17, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(13, (mkRat 20 13))], [(12, (mkRat 19 13))]]
/-- At leaf 31 of the 9-atom cover, part 15, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(15, (mkRat 2000 13))], [(1, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(13, (mkRat 20 13))], [(16, (mkRat 18 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 32 of the 9-atom cover, part 15, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(15, (mkRat 11 13))], [(17, (mkRat 12 13))], [(14, (mkRat 3400 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 4000 13))], [(12, (mkRat 19 13))]]
/-- At leaf 33 of the 9-atom cover, part 15, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(7, (mkRat 2200 13))], [(17, (mkRat 16 13))], [(16, (mkRat 17 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 4000 13))], [(12, (mkRat 19 13))]]
/-- At leaf 34 of the 9-atom cover, part 15, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 3200 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 4000 13))], [(16, (mkRat 18 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 35 of the 9-atom cover, part 15, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(14, (mkRat 3400 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 4000 13))], [(12, (mkRat 19 13))]]
/-- At leaf 36 of the 9-atom cover, part 15, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(14, (mkRat 3400 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 4000 13))], [(12, (mkRat 19 13))]]
/-- At leaf 37 of the 9-atom cover, part 15, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(16, (mkRat 11 13))], [(14, (mkRat 12 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 3000 13))], [(13, (mkRat 14 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 38 of the 9-atom cover, part 15, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(17, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(15, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 3000 13))], [(13, (mkRat 14 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 39 of the 9-atom cover, part 15, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(17, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(15, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 3000 13))], [(13, (mkRat 14 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 40 of the 9-atom cover, part 15, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 2000 13))], [(1, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(17, (mkRat 15 13))], [(13, (mkRat 14 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 41 of the 9-atom cover, part 15, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(3, (mkRat 2000 13))], [(1, (mkRat 1600 13))], [(17, (mkRat 9 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 42 of the 9-atom cover, part 15, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(15, (mkRat 2000 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 8 13))], [(2, (mkRat 1600 13))], [(17, (mkRat 15 13))], [(13, (mkRat 14 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 43 of the 9-atom cover, part 15, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(3, (mkRat 2000 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 8 13))], [(17, (mkRat 9 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 44 of the 9-atom cover, part 15, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(16, (mkRat 2200 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 3000 13))], [(13, 1)], [(15, (mkRat 3600 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 45 of the 9-atom cover, part 15, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(16, (mkRat 2000 13))], [(1, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(17, (mkRat 15 13))], [(13, 1)], [(15, (mkRat 3600 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 46 of the 9-atom cover, part 15, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(3, (mkRat 2000 13))], [(1, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(2, (mkRat 1600 13))], [(7, 200)], [(15, (mkRat 3600 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 47 of the 9-atom cover, part 15, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(17, (mkRat 2200 13))], [(2, (mkRat 1600 13))], [(3, (mkRat 3000 13))], [(14, 1)], [(15, (mkRat 2800 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 48 of the 9-atom cover, part 15, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(17, (mkRat 2000 13))], [(1, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(16, (mkRat 15 13))], [(14, 1)], [(15, (mkRat 2800 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 49 of the 9-atom cover, part 15, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(3, (mkRat 2000 13))], [(1, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(2, (mkRat 1600 13))], [(17, 200)], [(15, (mkRat 2800 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 50 of the 9-atom cover, part 15, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(3, (mkRat 2000 13))], [(1, (mkRat 1400 13))], [(14, (mkRat 8 13))], [(17, (mkRat 1800 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 51 of the 9-atom cover, part 15, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(15, (mkRat 11 13))], [(17, (mkRat 12 13))], [(16, (mkRat 17 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 4000 13))], [(12, (mkRat 18 13))]]
/-- At leaf 52 of the 9-atom cover, part 15, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(7, (mkRat 2200 13))], [(17, (mkRat 16 13))], [(4, (mkRat 3400 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 4000 13))], [(12, (mkRat 18 13))]]
/-- At leaf 53 of the 9-atom cover, part 15, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(15, (mkRat 11 13))], [(4, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(16, (mkRat 15 13))], [(17, (mkRat 20 13))], [(12, (mkRat 18 13))]]
/-- At leaf 54 of the 9-atom cover, part 15, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(1, (mkRat 1400 13))], [(15, (mkRat 11 13))], [(4, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 3000 13))], [(17, 1)], [(6, (mkRat 3600 13))]]
/-- At leaf 55 of the 9-atom cover, part 15, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(17, (mkRat 17 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 4000 13))], [(12, (mkRat 18 13))]]
/-- At leaf 56 of the 9-atom cover, part 15, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(16, (mkRat 12 13))], [(2, (mkRat 1600 13))], [(17, (mkRat 15 13))], [(18, (mkRat 20 13))], [(12, (mkRat 18 13))]]
/-- At leaf 57 of the 9-atom cover, part 15, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(16, (mkRat 12 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 3000 13))], [(18, 1)], [(6, (mkRat 3600 13))]]
/-- At leaf 58 of the 9-atom cover, part 15, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(4, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(18, (mkRat 4000 13))], [(16, (mkRat 9 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 59 of the 9-atom cover, part 15, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(4, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(14, (mkRat 3000 13))], [(16, (mkRat 9 13))], [(18, 200)], [(6, (mkRat 3600 13))]]
/-- At leaf 60 of the 9-atom cover, part 15, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(17, (mkRat 2000 13))], [(13, (mkRat 1400 13)), (17, (mkRat 1400 13))], [(4, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(6, (mkRat 4000 13))], [(12, (mkRat 9 13))]]
/-- At leaf 61 of the 9-atom cover, part 15, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(16, (mkRat 17 13))], [(9, (mkRat 1600 13))], [(17, (mkRat 18 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 62 of the 9-atom cover, part 15, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(6, (mkRat 3400 13))], [(9, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 63 of the 9-atom cover, part 15, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(17, (mkRat 9 13))], [(7, 200)], [(6, (mkRat 3600 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 64 of the 9-atom cover, part 15, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(17, (mkRat 12 13))], [(9, (mkRat 1600 13))], [(16, 1)], [(6, (mkRat 3600 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 65 of the 9-atom cover, part 15, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(15, (mkRat 11 13))], [(18, (mkRat 12 13))], [(17, (mkRat 17 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 18 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 66 of the 9-atom cover, part 15, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 2200 13))], [(18, (mkRat 16 13))], [(4, (mkRat 3400 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 18 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 67 of the 9-atom cover, part 15, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(15, (mkRat 11 13))], [(4, (mkRat 2400 13))], [(9, (mkRat 1600 13))], [(17, 1)], [(6, (mkRat 3600 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 68 of the 9-atom cover, part 15, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(15, (mkRat 11 13))], [(17, (mkRat 12 13))], [(6, (mkRat 3400 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 14 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 69 of the 9-atom cover, part 15, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 2200 13))], [(17, (mkRat 16 13))], [(18, (mkRat 17 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 14 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 70 of the 9-atom cover, part 15, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 2200 13))], [(6, (mkRat 3200 13))], [(9, (mkRat 1600 13))], [(18, 1)], [(4, (mkRat 2800 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 71 of the 9-atom cover, part 15, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(17, (mkRat 17 13))], [(2, (mkRat 1600 13))], [(15, (mkRat 4000 13))], [(12, (mkRat 18 13))]]
/-- At leaf 72 of the 9-atom cover, part 15, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(16, (mkRat 12 13))], [(2, (mkRat 1600 13))], [(17, (mkRat 15 13))], [(18, (mkRat 20 13))], [(12, (mkRat 18 13))]]
/-- At leaf 73 of the 9-atom cover, part 15, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(16, (mkRat 12 13))], [(2, (mkRat 1600 13))], [(15, (mkRat 3000 13))], [(18, 1)], [(6, (mkRat 3600 13))]]
/-- At leaf 74 of the 9-atom cover, part 15, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(18, (mkRat 4000 13))], [(16, (mkRat 9 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 75 of the 9-atom cover, part 15, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(15, (mkRat 3000 13))], [(16, (mkRat 9 13))], [(18, 200)], [(6, (mkRat 3600 13))]]
/-- At leaf 76 of the 9-atom cover, part 15, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(18, (mkRat 1400 13))], [(17, (mkRat 2000 13))], [(14, (mkRat 1600 13)), (17, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(6, (mkRat 4000 13))], [(12, (mkRat 9 13))]]
/-- At leaf 77 of the 9-atom cover, part 15, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(17, (mkRat 2000 13))], [(18, (mkRat 1400 13))], [(4, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(6, (mkRat 4000 13))], [(12, (mkRat 9 13))]]
/-- At leaf 78 of the 9-atom cover, part 15, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(16, (mkRat 17 13))], [(9, (mkRat 1600 13))], [(17, (mkRat 18 13))], [(15, (mkRat 3000 13))]]
/-- At leaf 79 of the 9-atom cover, part 15, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(6, (mkRat 3400 13))], [(9, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 80 of the 9-atom cover, part 15, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(17, (mkRat 9 13))], [(7, 200)], [(6, (mkRat 3600 13))], [(15, (mkRat 3000 13))]]
/-- At leaf 81 of the 9-atom cover, part 15, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(13, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 12 13))], [(9, (mkRat 1600 13))], [(16, 1)], [(6, (mkRat 3600 13))], [(15, (mkRat 3000 13))]]
/-- At leaf 82 of the 9-atom cover, part 15, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 2000 13)), (17, (mkRat 2000 13))], [(17, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(6, (mkRat 4000 13))], [(12, (mkRat 9 13))]]
/-- At leaf 83 of the 9-atom cover, part 15, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(14, (mkRat 2000 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(15, (mkRat 4000 13))], [(1, (mkRat 1800 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 84 of the 9-atom cover, part 15, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1200 13))], [(13, (mkRat 2000 13)), (16, (mkRat 2000 13))], [(16, (mkRat 1400 13))], [(4, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(7, (mkRat 3000 13))], [(6, (mkRat 4000 13))], [(12, (mkRat 9 13))]]
/-- At leaf 85 of the 9-atom cover, part 15, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(14, (mkRat 2000 13))], [(2, (mkRat 1600 13))], [(16, (mkRat 3000 13))], [(1, (mkRat 1800 13))], [(15, 200)], [(6, (mkRat 3600 13))]]
/-- At leaf 86 of the 9-atom cover, part 15, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(14, (mkRat 2000 13))], [(17, (mkRat 8 13))], [(18, (mkRat 9 13))], [(7, 200)], [(6, (mkRat 3600 13))], [(16, (mkRat 3000 13))]]
/-- At leaf 87 of the 9-atom cover, part 15, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(18, (mkRat 8 13))], [(17, (mkRat 8 13)), (18, (mkRat 8 13))], [(7, 200)], [(6, (mkRat 3600 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 88 of the 9-atom cover, part 15, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(17, (mkRat 8 13)), (18, (mkRat 1600 13))], [(18, (mkRat 1600 13))], [(7, 200)], [(6, (mkRat 3600 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 89 of the 9-atom cover, part 15, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(11, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(9, (mkRat 2000 13))], [(17, (mkRat 8 13))], [(18, (mkRat 1800 13))], [(7, 200)], [(6, (mkRat 3600 13))], [(2, (mkRat 3000 13))]]
/-- At leaf 90 of the 9-atom cover, part 15, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, 300)], [(9, 200)], [(4, (mkRat 700 3))], [(5, (mkRat 1100 3))], [(7, 300)], [(6, 400)], [(10, (mkRat 3 2))], [(11, (mkRat 4 3))], [(0, 300)]]
/-- At leaf 91 of the 9-atom cover, part 15, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, 300)], [(9, 200)], [(4, (mkRat 700 3))], [(5, (mkRat 1100 3))], [(7, 300)], [(6, 400)], [(3, 300)], [(11, (mkRat 5 3))], [(1, 300)]]
/-- At leaf 92 of the 9-atom cover, part 15, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, 300)], [(9, 200)], [(4, (mkRat 700 3))], [(11, (mkRat 1100 3))], [(7, 300)], [(6, 400)], [(10, (mkRat 5 3))], [(3, (mkRat 800 3))], [(0, 300)]]
/-- At leaf 93 of the 9-atom cover, part 15, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, 300)], [(9, 200)], [(12, (mkRat 7 6))], [(7, 300)], [(6, 400)], [(5, (mkRat 1000 3))], [(11, 200)], [(3, (mkRat 800 3))], [(0, 300)]]
/-- At leaf 94 of the 9-atom cover, part 15, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(2, 300)], [(9, 200)], [(12, (mkRat 4 3))], [(7, 300)], [(6, 400)], [(5, (mkRat 1000 3))], [(4, 200)], [(3, (mkRat 800 3))], [(0, 300)]]
/-- At leaf 95 of the 9-atom cover, part 15, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, 300)], [(5, (mkRat 1000 3))], [(4, 400)], [(11, (mkRat 1400 3))], [(12, (mkRat 1300 3))], [(0, (mkRat 800 3))]]
/-- At leaf 96 of the 9-atom cover, part 15, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, 300)], [(5, (mkRat 1000 3))], [(4, 400)], [(3, (mkRat 1400 3))], [(12, 300)], [(1, (mkRat 800 3))]]
/-- At leaf 97 of the 9-atom cover, part 15, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, 300)], [(5, (mkRat 1000 3))], [(10, 400)], [(11, (mkRat 1100 3))], [(3, (mkRat 1300 3))], [(0, (mkRat 800 3))]]
/-- At leaf 98 of the 9-atom cover, part 15, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, 300)], [(12, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1300 3))], [(0, (mkRat 800 3))]]
/-- At leaf 99 of the 9-atom cover, part 15, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(11, 300)], [(12, (mkRat 800 3))], [(5, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1300 3))], [(0, (mkRat 800 3))]]
/-- At leaf 100 of the 9-atom cover, part 15, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(12, (mkRat 4 3))], [(11, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1300 3))], [(0, (mkRat 800 3))]]
/-- At leaf 101 of the 9-atom cover, part 15, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(2, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(12, (mkRat 3 2))], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1300 3))], [(0, (mkRat 800 3))]]
/-- At leaf 102 of the 9-atom cover, part 15, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 2200 13))], [(4, 200)], [(2, (mkRat 1800 13))], [(11, (mkRat 15 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 103 of the 9-atom cover, part 15, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 2200 13))], [(4, 200)], [(12, (mkRat 1800 13))], [(11, (mkRat 8 13))], [(1, (mkRat 2800 13))]]
/-- At leaf 104 of the 9-atom cover, part 15, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 2200 13))], [(10, 200)], [(12, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(1, (mkRat 2800 13))]]
/-- At leaf 105 of the 9-atom cover, part 15, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1800 13))], [(12, (mkRat 2200 13))], [(10, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(1, (mkRat 2800 13))]]
/-- At leaf 106 of the 9-atom cover, part 15, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(12, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(1, (mkRat 2800 13))]]
/-- At leaf 107 of the 9-atom cover, part 15, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(1, (mkRat 2800 13))]]
/-- At leaf 108 of the 9-atom cover, part 15, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1600 13))], [(3, (mkRat 1400 13))], [(12, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(2, (mkRat 1600 13))], [(1, (mkRat 2800 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 60 in the 9-atom cover, part 15. -/
noncomputable def certificate60 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 60, [.subset 79, .subset 92, .gapLower 0, .subset 145, .gapLower 5, .subset 135, .gapLower 1, .subset 55, .gapLower 7, .subset 97, .gapLower 2],
    (simplexGroup01 ++
      simplexGroup02),
    .split ![0, -1, -1, 0, -1, 0, 1, -1, 1]
      (.split coordinateRow54
        (.split coordinateRow55
          (.split ![-269, 131, -269, -69, -69, 31, 31, -69, 131]
            (coverLeaf0)
            (.split ![-69, -69, -269, -69, -69, 31, 31, -69, 131]
              (coverLeaf1)
              (coverLeaf2)))
          (.split ![-69, 31, -169, -69, 31, -69, 31, 31, 31]
            (coverLeaf3)
            (.split ![-2, 1, -1, 0, -1, 0, 1, -1, 1]
              (coverLeaf4)
              (coverLeaf5))))
        (.split coordinateRow56
          (.split ![269, -131, 269, 69, 69, -331, 269, 69, -131]
            (coverLeaf6)
            (.split coordinateRow57
              (coverLeaf7)
              (coverLeaf8)))
          (.split coordinateRow57
            (coverLeaf9)
            (.split coordinateRow58
              (coverLeaf10)
              (coverLeaf11)))))
      (.split coordinateRow56
        (.split coordinateRow59
          (.split coordinateRow55
            (.split coordinateRow54
              (coverLeaf12)
              (coverLeaf13))
            (coverLeaf14))
          (.split coordinateRow55
            (.split coordinateRow54
              (coverLeaf15)
              (coverLeaf16))
            (coverLeaf17)))
        (.split coordinateRow59
          (.split coordinateRow58
            (coverLeaf18)
            (.split coordinateRow60
              (coverLeaf19)
              (coverLeaf20)))
          (.split coordinateRow60
            (.split coordinateRow58
              (coverLeaf21)
              (coverLeaf22))
            (.split ![0, -1, -1, 0, -1, 1, 0, 0, 0]
              (coverLeaf23)
              (coverLeaf24)))))⟩
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85]
/-- Affine form for split 1 of table row 61 in the 9-atom cover, part 15, with opposite signs on the two branches. -/
noncomputable def certificate61Cut01 : CubeRootCellForm 8 :=
  ![131, 131, -69, -69, -269, 131, -69, 131, -69]
/-- Affine cut subtree 2 assigning points of row 61 to simplices in the 9-atom cover, part 15. -/
noncomputable def certificate61Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow101
        (.split ![1, 0, 1, 0, -1, 0, 0, 0, 0]
          (.split coordinateRow167
            (.split coordinateRow168
              (.split coordinateRow104
                (coverLeaf25)
                (coverLeaf26))
              (.split coordinateRow169
                (coverLeaf27)
                (coverLeaf28)))
            (.split coordinateRow104
              (.split coordinateRow170
                (coverLeaf29)
                (coverLeaf30))
              (coverLeaf31)))
          (.split coordinateRow168
            (.split coordinateRow104
              (.split coordinateRow171
                (coverLeaf32)
                (coverLeaf33))
              (coverLeaf34))
            (.split coordinateRow169
              (coverLeaf35)
              (coverLeaf36))))
        (.split coordinateRow104
          (.split coordinateRow167
            (.split coordinateRow168
              (coverLeaf37)
              (.split coordinateRow169
                (coverLeaf38)
                (coverLeaf39)))
            (.split coordinateRow170
              (.split coordinateRow172
                (coverLeaf40)
                (coverLeaf41))
              (.split coordinateRow172
                (coverLeaf42)
                (coverLeaf43))))
          (.split ![0, 1, -1, 0, 0, -1, 1, 0, 0]
            (.split coordinateRow167
              (coverLeaf44)
              (.split coordinateRow172
                (coverLeaf45)
                (coverLeaf46)))
            (.split coordinateRow172
              (.split coordinateRow167
                (coverLeaf47)
                (coverLeaf48))
              (.split ![1, 0, -1, 0, 0, -1, 1, 0, 0]
                (coverLeaf49)
                (coverLeaf50)))))
/-- Affine cut subtree 3 assigning points of row 61 to simplices in the 9-atom cover, part 15. -/
noncomputable def certificate61Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow169
        (.split coordinateRow173
          (.split coordinateRow168
            (.split coordinateRow174
              (.split coordinateRow171
                (coverLeaf51)
                (coverLeaf52))
              (.split coordinateRow96
                (coverLeaf53)
                (coverLeaf54)))
            (.split coordinateRow175
              (.split coordinateRow174
                (coverLeaf55)
                (.split coordinateRow96
                  (coverLeaf56)
                  (coverLeaf57)))
              (.split coordinateRow167
                (.split coordinateRow176
                  (coverLeaf58)
                  (coverLeaf59))
                (coverLeaf60))))
          (.split ![69, 269, 269, 69, -131, 69, -131, -131, 69]
            (.split coordinateRow136
              (.split coordinateRow177
                (coverLeaf61)
                (coverLeaf62))
              (.split coordinateRow178
                (coverLeaf63)
                (coverLeaf64)))
            (.split coordinateRow177
              (.split coordinateRow136
                (.split coordinateRow179
                  (coverLeaf65)
                  (coverLeaf66))
                (coverLeaf67))
              (.split coordinateRow179
                (coverLeaf68)
                (.split coordinateRow141
                  (coverLeaf69)
                  (coverLeaf70))))))
        (.split ![0, -1, -1, 0, 0, 0, -1, 1, 0]
          (.split coordinateRow173
            (.split coordinateRow175
              (.split coordinateRow174
                (coverLeaf71)
                (.split coordinateRow96
                  (coverLeaf72)
                  (coverLeaf73)))
              (.split coordinateRow167
                (.split coordinateRow176
                  (coverLeaf74)
                  (coverLeaf75))
                (.split coordinateRow170
                  (coverLeaf76)
                  (coverLeaf77))))
            (.split coordinateRow136
              (.split coordinateRow177
                (coverLeaf78)
                (coverLeaf79))
              (.split coordinateRow178
                (coverLeaf80)
                (coverLeaf81))))
          (.split ![0, 1, -1, 0, -1, 0, -1, 1, 0]
            (.split coordinateRow170
              (.split ![0, 0, 0, 0, -1, 0, -1, 1, 0]
                (coverLeaf82)
                (coverLeaf83))
              (coverLeaf84))
            (.split ![1, 0, -1, 0, -1, 0, -1, 1, 0]
              (coverLeaf85)
              (.split ![69, -131, -131, 69, -131, 69, -131, 269, -131]
                (.split ![69, -131, -131, 69, -131, -131, -331, 269, 69]
                  (coverLeaf86)
                  (coverLeaf87))
                (.split ![0, 0, 0, 0, 0, 1, 1, 0, -1]
                  (coverLeaf88)
                  (coverLeaf89))))))
/-- Affine cut subtree 1 assigning points of row 61 to simplices in the 9-atom cover, part 15. -/
noncomputable def certificate61Cover01 : CubeRootPolytopeCutTree 8 := .split certificate61Cut01 certificate61Cover02 certificate61Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 61 in the 9-atom cover, part 15. -/
noncomputable def certificate61 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 61, [.subset 135, .subset 99, .subset 259, .subset 160, .gapLower 5, .subset 55, .gapLower 1, .gapLower 0, .subset 112, .subset 272, .subset 145, .gapLower 2],
    (simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    certificate61Cover01⟩
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90]

end LeanGoldbach.CubeRootNinePolytopePart15
