module github.com/kaspanet/kasparov

go 1.23

require (
	github.com/eclipse/paho.mqtt.golang v1.2.0
	github.com/go-pg/pg/v9 v9.1.3
	github.com/golang-migrate/migrate/v4 v4.7.1
	github.com/gorilla/handlers v1.4.2
	github.com/gorilla/mux v1.7.3
	github.com/jessevdk/go-flags v1.4.0
	github.com/kaspanet/go-secp256k1 v0.0.2
	github.com/kaspanet/kaspad v0.6.2
	github.com/pkg/errors v0.9.1
)

require (
	github.com/btcsuite/go-socks v0.0.0-20170105172521-4720035b7bfd // indirect
	github.com/btcsuite/websocket v0.0.0-20150119174127-31079b680792 // indirect
	github.com/codemodus/kace v0.5.1 // indirect
	github.com/go-pg/urlstruct v0.3.0 // indirect
	github.com/go-pg/zerochecker v0.1.1 // indirect
	github.com/golang/protobuf v1.4.2 // indirect
	github.com/golang/snappy v0.0.1 // indirect
	github.com/hashicorp/errwrap v1.0.0 // indirect
	github.com/hashicorp/go-multierror v1.0.0 // indirect
	github.com/jinzhu/inflection v1.0.0 // indirect
	github.com/jrick/logrotate v1.0.0 // indirect
	github.com/lib/pq v1.0.0 // indirect
	github.com/segmentio/encoding v0.1.10 // indirect
	github.com/syndtr/goleveldb v1.0.1-0.20190923125748-758128399b1d // indirect
	github.com/vmihailenco/bufpool v0.1.5 // indirect
	github.com/vmihailenco/msgpack/v4 v4.3.7 // indirect
	github.com/vmihailenco/tagparser v0.1.1 // indirect
	golang.org/x/crypto v0.0.0-20200323165209-0ec3e9974c59 // indirect
	golang.org/x/net v0.0.0-20200222033325-078779b8f2d8 // indirect
	google.golang.org/appengine v1.6.5 // indirect
	google.golang.org/protobuf v1.25.0 // indirect
	mellium.im/sasl v0.2.1 // indirect
)

replace github.com/kaspanet/kaspad => ../kaspad-0.6.2
