import Offset
/- Rows added to a base: a list of row specifications whose guards hold extends an
   α-supply of the base by the legs of the rows. -/
namespace Spider.Pack
open Cover
set_option maxHeartbeats 0
set_option maxRecDepth 8000
/- A row: its width, direction and difference, with an optional one-vertex prefix. -/
structure RowSpec where
  width : Int
  dir : Int
  delta : Int
  prefixV : Option Int

namespace RowSpec
def pre (r : RowSpec) := r.prefixV.toList
def first (r : RowSpec) := match r.prefixV with
  | none => r.delta
  | some b => b - r.delta
def size (r : RowSpec) := r.width + r.pre.length
def gap (rs : List RowSpec) := total (rs.map width)
def depths : List RowSpec → Bag
  | [] => []
  | r::rs => gap (r::rs) :: depths rs

def fits (r : RowSpec) :=
  1 ≤ r.width ∧ 0 ≤ r.delta ∧ ∀ z ∈ r.prefixV, 0 ≤ z

def guards : Int → List RowSpec → Prop
  | _, [] => True
  | a, r::rs =>
      Guard a r.width (gap rs) r.first r.dir ∧ guards (a+K r.width r.dir) rs

theorem chain (c : PathsAll) {rs : List RowSpec} {a : Int} (b : ∀ r ∈ rs, fits r) (g : guards a rs) :
    Run a (rs.map size) (gap rs) (rs.flatMap pre) (rs.map delta) (depths rs) := by
  induction rs generalizing a with
  | nil => exact startRun _
  | cons r rs ih =>
    obtain ⟨hw,hd,hp⟩ := b r (by simp)
    refine freeStep c a r.width (gap rs) r.first r.delta r.dir r.size r.pre hw hd rfl ?_ g.1
      (ih (fun i hi => b i (by simp [hi])) g.2)
    cases r with
    | mk w d k z =>
      cases z with
      | none => exact Or.inl ⟨rfl,rfl⟩
      | some z => exact Or.inr ⟨z,rfl,hp z rfl,by simp [first];omega⟩

theorem finishAll (c : PathsAll) {A : Arms} (rs : List RowSpec) (ha : Alpha A)
    (b : ∀ r ∈ rs, fits r) (g : guards (cut A+1) rs)
    (e : (rs.map delta).Perm (depths rs))
    (p : (rs.flatMap pre).Perm (I (total A+gap rs+1) (rs.flatMap pre).length)) :
    HZ (A ++ rs.map size) := endRun ha (chain c b g) e p

end RowSpec

theorem offsets (u : List Nat) {x y : Int} {P : Bag}
    (h : P = u.map (fun j => x + ((1+j:Nat):Int) + y))
    (hp : u.Perm (List.range u.length)) : P.Perm (I (x+y+1) P.length) := by
  subst P
  rw [List.length_map, I, Int.toNat_natCast]
  apply (hp.map _).trans
  suffices (fun (j : Nat) => x + ((1+j:Nat):Int) + y) =
      (fun j : Nat => (j:Int)+(x+y+1)) by rw [this]
  funext j
  omega

end Spider.Pack
