# java-df-distroless

Bölüm 3 — distroless runtime tabanı.

Runtime `gcr.io/distroless/java21-debian12`, jar tam adıyla kopyalanır, `CMD ["/app.jar"]` (distroless'in `ENTRYPOINT ["java","-jar"]` varsayılanına dayanır). Shell yok.

Beklenen (🔴 gözlem): distroless base/entrypoint kombinasyonu komuta'nın varsayımlarıyla uyuşmayabilir.
