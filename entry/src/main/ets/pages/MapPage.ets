import { map, mapCommon, MapComponent } from '@kit.MapKit';
import router from '@ohos.router';
import { getDrivingRoute } from '../apis/CityApi';
import { BusinessError } from '@kit.BasicServicesKit';

interface HmsPoint { lat: number; lng: number }
interface HmsStep { polyline?: HmsPoint[] }
interface HmsPath { steps?: HmsStep[] }
interface HmsRoute { paths?: HmsPath[] }
interface HmsRouteResponse { routes?: HmsRoute[] }

@Entry
@Component
struct MapPage {
  @State mapOption: mapCommon.MapOptions | undefined = undefined;
  private mapController: map.MapComponentController | undefined = undefined;
  private fromLat: number = 0;
  private fromLon: number = 0;
  private toLat: number = 0;
  private toLon: number = 0;

  calculateZoomLevel(lat1: number, lng1: number, lat2: number, lng2: number): number {
    const latRange = 180;
    const lngRange = 360;
    const zoomLat = Math.log2(latRange / Math.abs(lat2 - lat1));
    const zoomLng = Math.log2(lngRange / Math.abs(lng2 - lng1));
    const zoom = Math.min(zoomLat, zoomLng);
    const z = Math.ceil(isFinite(zoom) ? zoom : 12);
    return Math.max(10, Math.min(17, z));
  }

  aboutToAppear() {
    const params = router.getParams() as Record<string, number>;
    this.fromLat = params?.fromLat ?? 23.125178;
    this.fromLon = params?.fromLon ?? 113.280637;
    this.toLat = params?.toLat ?? 23.125178;
    this.toLon = params?.toLon ?? 113.280637;
    
    console.log(`[MapPage] params: from(${this.fromLat},${this.fromLon}) -> to(${this.toLat},${this.toLon})`);
    
    const centerLat = (this.fromLat + this.toLat) / 2;
    const centerLon = (this.fromLon + this.toLon) / 2;
    const zoom = this.calculateZoomLevel(this.fromLat, this.fromLon, this.toLat, this.toLon);
    this.mapOption = {
      position: { target: { latitude: centerLat, longitude: centerLon }, zoom }
    };
  }

  callback = async (err: BusinessError | undefined, mapController: map.MapComponentController) => {
    if (!err) {
      this.mapController = mapController;
      this.addMarkers();
      const centerLat = (this.fromLat + this.toLat) / 2;
      const centerLon = (this.fromLon + this.toLon) / 2;
      const zoom = this.calculateZoomLevel(this.fromLat, this.fromLon, this.toLat, this.toLon);
      try {
        this.mapController?.moveCamera({ target: { latitude: centerLat, longitude: centerLon }, zoom });
      } catch (e) {
        console.error(`[MapPage] moveCamera error: ${JSON.stringify(e)}`);
      }
      await this.drawRoute();
    } else {
      console.error('Map init error: ' + JSON.stringify(err));
    }
  };

  addMarkers() {
    if (!this.mapController) return;
    this.mapController.addMarker({ position: { latitude: this.fromLat, longitude: this.fromLon }, title: '我', clickable: true });
    this.mapController.addMarker({ position: { latitude: this.toLat, longitude: this.toLon }, title: '商家', clickable: true });
  }

  async drawRoute() {
    try {
      let result = await getDrivingRoute(this.fromLat, this.fromLon, this.toLat, this.toLon);
      let data = JSON.parse(result.result.toString()) as HmsRouteResponse;
      let points: mapCommon.LatLng[] = [];
      
      if (data && data.routes && data.routes.length > 0) {
        let route = data.routes[0];
        let paths = route.paths;
        if (paths && paths.length > 0) {
          let steps = paths[0].steps;
          if (steps) {
            steps.forEach((step: HmsStep) => {
              if (step.polyline) {
                step.polyline.forEach((p: HmsPoint) => { points.push({ latitude: p.lat, longitude: p.lng }); });
              }
            });
          }
        }
      }
      
      if (points.length === 0) {
        console.warn('[MapPage] route empty, fallback to straight line');
        points = [
          { latitude: this.fromLat, longitude: this.fromLon },
          { latitude: this.toLat, longitude: this.toLon }
        ];
      }
      
      this.mapController?.addPolyline({ points, color: 0xFF0000FF, width: 5 });
      
    } catch (err) {
      console.error('Route error: ' + JSON.stringify(err));
      // 降级：绘制直线
      this.mapController?.addPolyline({
        points: [
          { latitude: this.fromLat, longitude: this.fromLon },
          { latitude: this.toLat, longitude: this.toLon }
        ],
        color: 0xFF0000FF,
        width: 5
      });
    }
  }

  build() {
    Column() {
      Stack({ alignContent: Alignment.Start }) {
        Text('路径规划').width('100%').height(60).fontSize(20).textAlign(TextAlign.Center)
        Image($r('app.media.iv_back_selected')).width(40).height(40).onClick(() => { router.back(); }).margin({ left: 10 })
      }.height(60).width('100%').margin({ top: 10 })

      if (this.mapOption) {
        MapComponent({ mapOptions: this.mapOption, mapCallback: this.callback }).width('100%').layoutWeight(1)
      }
    }
    .width('100%')
    .height('100%')
  }
}
