[CmdletBinding()]
param(
    [ValidateRange(1, 16)]
    [int]$MaxWidth = 16
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$Root = Split-Path -Parent $PSScriptRoot
$Ghdl = (Get-Command ghdl -CommandType Application -ErrorAction Stop).Source
$Yosys = (Get-Command yosys -CommandType Application -ErrorAction Stop).Source
$SimDir = Join-Path $Root 'build/simulation'
$FormalDir = Join-Path $Root 'build/formal'

New-Item -ItemType Directory -Force $SimDir, $FormalDir | Out-Null

Push-Location $Root
try {
    Push-Location $SimDir
    try {
        & $Ghdl -a --std=08 (Join-Path $Root 'counter.vhd') (Join-Path $Root 'tb_counter.vhd')
        if ($LASTEXITCODE -ne 0) { throw 'GHDL analysis failed.' }

        & $Ghdl -e --std=08 tb_counter
        if ($LASTEXITCODE -ne 0) { throw 'GHDL elaboration failed.' }

        foreach ($Width in 1..$MaxWidth) {
            $Log = Join-Path $SimDir "simulation_$Width.log"
            Write-Host "Simulation: WIDTH = $Width"
            & $Ghdl -r --std=08 tb_counter "-gWIDTH=$Width" --assert-level=error |
                Tee-Object -FilePath $Log
            if ($LASTEXITCODE -ne 0) { throw "Simulation failed for WIDTH = $Width." }
            if (-not (Select-String -Path $Log -SimpleMatch "All tests passed. WIDTH = $Width" -Quiet)) {
                throw "Simulation completion marker missing for WIDTH = $Width."
            }
        }
    }
    finally {
        Pop-Location
    }

    foreach ($Width in 1..$MaxWidth) {
        $Netlist = "build/formal/counter_$Width.v"
        $Log = "build/formal/proof_$Width.log"
        Write-Host "Formal: WIDTH = $Width"

        & $Ghdl --synth --std=08 "-gWIDTH=$Width" --out=verilog "-o=$Netlist" counter.vhd -e counter
        if ($LASTEXITCODE -ne 0) { throw "Verilog generation failed for WIDTH = $Width." }

        $Proof = "read_verilog $Netlist counter_formal.v; chparam -set WIDTH $Width counter_formal; hierarchy -check -top counter_formal; proc; flatten; setattr -unset init w:*; opt; dffunmap; check -assert; sat -seq 2 -prove-skip 1 -prove ok 1 -verify -show-ports"
        & $Yosys -l $Log -p $Proof
        if ($LASTEXITCODE -ne 0) { throw "SAT verification failed for WIDTH = $Width." }
    }

    Write-Host "Simulation and SAT verification passed for all widths 1..$MaxWidth."
}
finally {
    Pop-Location
}
