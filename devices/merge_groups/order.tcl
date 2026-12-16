property default
foreach side {1 2} {
    catch {property "-circuit$side rm" series enable}
    catch {property "-circuit$side rm" parallel enable}
    catch {property "-circuit$side unit" series enable}
    catch {property "-circuit$side unit" parallel enable}
}
