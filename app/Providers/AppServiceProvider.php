<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use App\Models\GeneralSetting;
use App\Models\Category;
use App\Models\Brand;
use App\Models\SocialMedia;
use App\Models\Contact;
use App\Models\CreatePage;
use App\Models\OrderStatus;
use App\Models\EcomPixel;
use App\Models\Order;
use App\Models\Offercategory;
use Cart;
class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot()
    {
        $generalsetting = GeneralSetting::where('status',1)->limit(1)->first();
        view()->share('generalsetting',$generalsetting);

        $sidecategories = Category::where('parent_id','=','0')->where('status',1)->select('id','name','slug','status','image')->get();
        view()->share('sidecategories',$sidecategories);

        // $menucategories = Category::where('parent_id','=','0')->limit(10)->where('status',1)->select('id','name','slug','status','image')->get();
        // view()->share('menucategories',$menucategories);

        $menucategories = Category::with('childrenCategories')->where('parent_id','=','0')->limit(6)->where('status',1)->select('id','name','slug','status','image')->latest()->get();
        view()->share('menucategories',$menucategories);

        $offercategories = Offercategory::with('products')->where('status',1)->latest()->limit(2)->get();
        view()->share('offercategories',$offercategories);

        $offerCatFirst = Offercategory::with('products')->where('status',1)->latest()->first();
        view()->share('offerCatFirst',$offerCatFirst);



        $contact = Contact::where('status',1)->first();
        view()->share('contact',$contact);

        $socialicons = SocialMedia::where('status',1)->get();
        view()->share('socialicons',$socialicons);

        $pages = CreatePage::where('status',1)->limit(3)->get();
        view()->share('pages',$pages);

        // $brands = Brand::with('products')->where('status',1)->get();
        $brands = Brand::with(['products' => function($query) {
            $query->where('status', 1); // Filter products with status == 1
        }])->where('status', 1)->get();
        view()->share('brands',$brands);

        $neworder = Order::where('order_status','1')->count();
        view()->share('neworder',$neworder);

        $pendingorder = Order::where('order_status','1')->latest()->limit(9)->get();
        view()->share('pendingorder',$pendingorder);

        $orderstatus = OrderStatus::get();
        view()->share('orderstatus',$orderstatus);

        $pixels = EcomPixel::where('status',1)->get();
        view()->share('pixels',$pixels);

        $carts = Cart::instance('shopping')->content();
        view()->share('carts',$carts);

        /*$pages = CreatePage::whereStatus(1)->get();
        view()->share('pages',$pages);*/

    }
}
