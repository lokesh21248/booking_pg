import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/property_model.dart';
import '../../../data/repositories/property_repository.dart';

// ─── Events ───────────────────────────────────────────────────────────────────
abstract class PropertyEvent extends Equatable {
  @override List<Object?> get props => [];
}

class PropertyLoadEvent extends PropertyEvent {
  final int page;
  final double? minPrice, maxPrice;
  final int? guests;
  final String? search;
  final bool refresh;
  PropertyLoadEvent({this.page = 1, this.minPrice, this.maxPrice, this.guests, this.search, this.refresh = false});
  @override List<Object?> get props => [page, minPrice, maxPrice, guests, search, refresh];
}

class PropertyLoadDetailEvent extends PropertyEvent {
  final String id;
  PropertyLoadDetailEvent(this.id);
  @override List<Object?> get props => [id];
}

// ─── States ───────────────────────────────────────────────────────────────────
abstract class PropertyState extends Equatable {
  @override List<Object?> get props => [];
}
class PropertyInitialState  extends PropertyState {}
class PropertyLoadingState  extends PropertyState {}
class PropertyLoadingMoreState extends PropertyState {
  final List<PropertyModel> current;
  PropertyLoadingMoreState(this.current);
  @override List<Object?> get props => [current];
}

class PropertyLoadedState extends PropertyState {
  final List<PropertyModel> properties;
  final bool hasMore;
  final int page;
  PropertyLoadedState({required this.properties, this.hasMore = true, this.page = 1});
  @override List<Object?> get props => [properties, hasMore, page];
}

class PropertyDetailLoadedState extends PropertyState {
  final PropertyModel property;
  PropertyDetailLoadedState(this.property);
  @override List<Object?> get props => [property];
}

class PropertyErrorState extends PropertyState {
  final String message;
  PropertyErrorState(this.message);
  @override List<Object?> get props => [message];
}

// ─── BLoC ─────────────────────────────────────────────────────────────────────
class PropertyBloc extends Bloc<PropertyEvent, PropertyState> {
  final PropertyRepository _repo;

  PropertyBloc(this._repo) : super(PropertyInitialState()) {
    on<PropertyLoadEvent>(_onLoad);
    on<PropertyLoadDetailEvent>(_onLoadDetail);
  }

  Future<void> _onLoad(PropertyLoadEvent event, Emitter<PropertyState> emit) async {
    final isLoadMore = !event.refresh && event.page > 1;

    if (isLoadMore && state is PropertyLoadedState) {
      emit(PropertyLoadingMoreState((state as PropertyLoadedState).properties));
    } else {
      emit(PropertyLoadingState());
    }

    try {
      final props = await _repo.getProperties(
        page: event.page,
        minPrice: event.minPrice,
        maxPrice: event.maxPrice,
      );

      List<PropertyModel> all = [];
      if (isLoadMore && state is PropertyLoadingMoreState) {
        final currentProps = (state as PropertyLoadingMoreState).current;
        all = [...currentProps, ...props];
      } else {
        all = props;
      }

      emit(PropertyLoadedState(
        properties: all,
        hasMore: props.length == 20,
        page: event.page,
      ));
    } catch (e) {
      emit(PropertyErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onLoadDetail(PropertyLoadDetailEvent event, Emitter<PropertyState> emit) async {
    emit(PropertyLoadingState());
    try {
      final prop = await _repo.getPropertyById(event.id);
      emit(PropertyDetailLoadedState(prop));
    } catch (e) {
      emit(PropertyErrorState(e.toString()));
    }
  }
}
