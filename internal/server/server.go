package server

import (
	"context"

	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
	"google.golang.org/protobuf/types/known/emptypb"

	"github.com/dimag/golang-boilerplate/api/gen"
)

type Server struct {
	gen.UnimplementedBoilerplateServiceServer
}

func New() *Server {
	return &Server{}
}

func (s *Server) Health(ctx context.Context, req *emptypb.Empty) (*gen.HealthResponse, error) {
	return &gen.HealthResponse{
		Status: "ok",
	}, nil
}

func (s *Server) Echo(ctx context.Context, req *gen.EchoRequest) (*gen.EchoResponse, error) {
	if len(req.Message) > 10 {
		return nil, status.Errorf(codes.InvalidArgument, "message too long: max 10 characters allowed")
	}

	return &gen.EchoResponse{
		Message: req.Message,
	}, nil
}
