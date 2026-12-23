import Eleven.Plan

/- For each combination of order, signs and prefixes, the rows can be added to any supply base. -/
namespace Spider.Pack.Selection
open RowSpec
set_option maxHeartbeats 2500000
set_option maxRecDepth 6000

def row1 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,-1,0,none),(z,1,2,none),(w,0,1,none)]

theorem run1 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row1 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,-1,0,none),(z,1,2,none),(w,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row2 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,1,2,none),(z-1,1,0,some 0),(w,0,1,none)]

theorem run2 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row2 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,1,2,none),(z-1,1,0,some 0),(w,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row3 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,-1,0,none),(z,1,2,none),(w-1,0,1,some 0)]

theorem run3 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row3 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,-1,0,none),(z,1,2,none),(w-1,0,1,some 0)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row4 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,-1,0,none),(z,-1,1,none),(w,0,2,none)]

theorem run4 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row4 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,-1,0,none),(z,-1,1,none),(w,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row5 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,1,2,none),(z,-1,0,none),(w,0,1,none)]

theorem run5 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row5 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,1,2,none),(z,-1,0,none),(w,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row6 (s t x y z w : Int) : Prop :=
  passes s t [(x-1,-1,3,some 0),(y,-1,0,none),(z,1,2,none),(w,0,1,none)]

theorem run6 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row6 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x-1,-1,3,some 0),(y,-1,0,none),(z,1,2,none),(w,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row7 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,-1,0,none),(z-1,-1,2,some 0),(w,0,1,none)]

theorem run7 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row7 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,-1,0,none),(z-1,-1,2,some 0),(w,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row8 (s t x y z w : Int) : Prop :=
  passes s t [(x-1,-1,3,some 0),(y,-1,0,none),(z,-1,1,none),(w,0,2,none)]

theorem run8 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row8 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x-1,-1,3,some 0),(y,-1,0,none),(z,-1,1,none),(w,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row9 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y-1,1,0,some 0),(z,-1,1,none),(w,0,2,none)]

theorem run9 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row9 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y-1,1,0,some 0),(z,-1,1,none),(w,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row10 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,-1,0,none),(z,-1,1,none),(w-1,0,2,some 0)]

theorem run10 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row10 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,-1,0,none),(z,-1,1,none),(w-1,0,2,some 0)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row11 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,-1,0,none),(z-1,1,1,some 0),(w,0,2,none)]

theorem run11 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row11 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,-1,0,none),(z-1,1,1,some 0),(w,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row12 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y-1,1,0,some 0),(z,1,2,none),(w,0,1,none)]

theorem run12 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row12 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y-1,1,0,some 0),(z,1,2,none),(w,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row13 (s t x y z w : Int) : Prop :=
  passes s t [(x,1,3,none),(y,-1,0,none),(z-1,-1,2,some 0),(w-1,0,1,some 1)]

theorem run13 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row13 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x,1,3,none),(y,-1,0,none),(z-1,-1,2,some 0),(w-1,0,1,some 1)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row14 (s t x y z w v : Int) : Prop :=
  passes s t [(x-1,-1,4,some 0),(y,-1,0,none),(z,-1,1,none),(w,-1,2,none),(v,0,3,none)]

theorem run14 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row14 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x-1,-1,4,some 0),(y,-1,0,none),(z,-1,1,none),(w,-1,2,none),(v,0,3,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row15 (s t x y z w v : Int) : Prop :=
  passes s t [(x,1,4,none),(y,-1,0,none),(z,1,3,none),(w,-1,1,none),(v,0,2,none)]

theorem run15 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row15 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x,1,4,none),(y,-1,0,none),(z,1,3,none),(w,-1,1,none),(v,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row16 (s t x y z : Int) : Prop :=
  passes s t [(x,1,2,none),(y,-1,0,none),(z-1,0,1,some 0)]

theorem run16 {A : Arms} (ha : Alpha A) (x y z : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z)
    (ok : row16 (cut A) (total A) x y z) :
    HZ (A ++ [x,y,z]) := by
  let table : List Step := [(x,1,2,none),(y,-1,0,none),(z-1,0,1,some 0)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row17 (s t x y z w v : Int) : Prop :=
  passes s t [(x-1,-1,4,some 0),(y,-1,0,none),(z,-1,1,none),(w,1,3,none),(v,0,2,none)]

theorem run17 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row17 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x-1,-1,4,some 0),(y,-1,0,none),(z,-1,1,none),(w,1,3,none),(v,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row18 (s t x y z w v : Int) : Prop :=
  passes s t [(x-1,-1,4,some 3),(y-1,1,0,some 2),(z-1,1,1,some 4),(w-1,-1,3,some 1),(v-1,0,2,some 0)]

theorem run18 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row18 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x-1,-1,4,some 3),(y-1,1,0,some 2),(z-1,1,1,some 4),(w-1,-1,3,some 1),(v-1,0,2,some 0)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row19 (s t x y z w : Int) : Prop :=
  passes s t [(x-1,-1,3,some 0),(y-1,1,0,some 3),(z-1,-1,2,some 2),(w-1,0,1,some 1)]

theorem run19 {A : Arms} (ha : Alpha A) (x y z w : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w)
    (ok : row19 (cut A) (total A) x y z w) :
    HZ (A ++ [x,y,z,w]) := by
  let table : List Step := [(x-1,-1,3,some 0),(y-1,1,0,some 3),(z-1,-1,2,some 2),(w-1,0,1,some 1)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row20 (s t x y z : Int) : Prop :=
  passes s t [(x-1,-1,2,some 0),(y,-1,0,none),(z,0,1,none)]

theorem run20 {A : Arms} (ha : Alpha A) (x y z : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z)
    (ok : row20 (cut A) (total A) x y z) :
    HZ (A ++ [x,y,z]) := by
  let table : List Step := [(x-1,-1,2,some 0),(y,-1,0,none),(z,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row21 (s t x y z w v : Int) : Prop :=
  passes s t [(x,1,4,none),(y,-1,0,none),(z,1,3,none),(w,-1,1,none),(v-1,0,2,some 0)]

theorem run21 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row21 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x,1,4,none),(y,-1,0,none),(z,1,3,none),(w,-1,1,none),(v-1,0,2,some 0)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row22 (s t x y z w v : Int) : Prop :=
  passes s t [(x,1,4,none),(y-1,1,0,some 0),(z,1,3,none),(w,-1,1,none),(v,0,2,none)]

theorem run22 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row22 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x,1,4,none),(y-1,1,0,some 0),(z,1,3,none),(w,-1,1,none),(v,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row23 (s t x y z : Int) : Prop :=
  passes s t [(x,1,2,none),(y-1,1,0,some 0),(z,0,1,none)]

theorem run23 {A : Arms} (ha : Alpha A) (x y z : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z)
    (ok : row23 (cut A) (total A) x y z) :
    HZ (A ++ [x,y,z]) := by
  let table : List Step := [(x,1,2,none),(y-1,1,0,some 0),(z,0,1,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row24 (s t x y z w v : Int) : Prop :=
  passes s t [(x,1,4,none),(y,-1,0,none),(z,1,3,none),(w-1,1,1,some 0),(v,0,2,none)]

theorem run24 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row24 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x,1,4,none),(y,-1,0,none),(z,1,3,none),(w-1,1,1,some 0),(v,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

def row25 (s t x y z w v : Int) : Prop :=
  passes s t [(x,1,4,none),(y,-1,0,none),(z,-1,1,none),(w-1,-1,3,some 0),(v,0,2,none)]

theorem run25 {A : Arms} (ha : Alpha A) (x y z w v : Int)
    (pos : 2 ≤ x ∧ 2 ≤ y ∧ 2 ≤ z ∧ 2 ≤ w ∧ 2 ≤ v)
    (ok : row25 (cut A) (total A) x y z w v) :
    HZ (A ++ [x,y,z,w,v]) := by
  let table : List Step := [(x,1,4,none),(y,-1,0,none),(z,-1,1,none),(w-1,-1,3,some 0),(v,0,2,none)]
  let rs := compile (total A) table
  have hn : 0 ≤ total A := by obtain ⟨_,_,_,_,_,_,m,l,_⟩ := ha; omega
  suffices hz : HZ (A ++ rs.map RowSpec.size) by
    simpa [rs,table,compile,RowSpec.size,pre] using hz
  apply RowSpec.finishAll allPaths rs ha
  · simp [rs,table,compile,total,RowSpec.fits]
    omega
  · exact ok
  · simp [rs,table,compile,depths,RowSpec.gap,total] <;> shuffle
  · exact offsets (table.filterMap (fun t => t.2.2.2)) rfl (by simp [table] <;> decide)

#print axioms run25
end Spider.Pack.Selection
