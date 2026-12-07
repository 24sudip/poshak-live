namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AttributeImage extends Model
{
    use HasFactory;
protected $guarded = ['attribute_image'];
    protected $fillable = ['attribute_id', 'image'];
  

    /**
     * Define the foreign key relationship with Attribute.
     */
    public function attribute()
    {
        return $this->belongsTo(Attribute::class, 'attribute_id', 'id')->onDelete('cascade');
    }
    
    
    
}