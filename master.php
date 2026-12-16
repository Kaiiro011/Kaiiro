<?php
require_once __DIR__.'/config/database.php';
require_once __DIR__.'/includes/auth.php';
wajibRole(['Admin','Operator Prodi']);
// Allowlist ini dicocokkan dengan CREATE TABLE dan deklarasi AUTO_INCREMENT pada SQL asli.
$master = [
 'prodi'=>['label'=>'Program Studi','pk'=>'ID_Prodi','auto'=>false,'fields'=>['ID_Prodi'=>['label'=>'ID Prodi','type'=>'number'],'Nama_Prodi'=>['label'=>'Nama Program Studi','type'=>'text']]],
 'bidang_keahlian'=>['label'=>'Bidang Keahlian','pk'=>'ID_Bidang','auto'=>false,'fields'=>['ID_Bidang'=>['label'=>'ID Bidang','type'=>'text'],'Nama_Bidang'=>['label'=>'Nama Bidang','type'=>'text'],'Deskripsi'=>['label'=>'Deskripsi','type'=>'textarea']]],
 'jenis_administrasi'=>['label'=>'Jenis Administrasi','pk'=>'ID_Jenis_Administrasi','auto'=>true,'fields'=>['Nama_Jenis'=>['label'=>'Nama Jenis','type'=>'text'],'Deskripsi'=>['label'=>'Deskripsi','type'=>'textarea']]],
 'kategori_barang'=>['label'=>'Kategori Barang','pk'=>'ID_Kategori_Barang','auto'=>true,'fields'=>['Nama_Kategori'=>['label'=>'Nama Kategori','type'=>'text'],'Deskripsi'=>['label'=>'Deskripsi','type'=>'textarea']]],
 'kategori_lomba'=>['label'=>'Kategori Lomba','pk'=>'ID_Kategori','auto'=>true,'fields'=>['Nama_Kategori'=>['label'=>'Nama Kategori','type'=>'text'],'Deskripsi'=>['label'=>'Deskripsi','type'=>'textarea']]],
 'lokasi_penyimpanan'=>['label'=>'Lokasi Penyimpanan','pk'=>'ID_Lokasi','auto'=>true,'fields'=>['Nama_Lokasi'=>['label'=>'Nama Lokasi','type'=>'text'],'Keterangan'=>['label'=>'Keterangan','type'=>'textarea']]],
 'perlombaan'=>['label'=>'Perlombaan','pk'=>'ID_Lomba','auto'=>true,'fields'=>['Nama_Lomba'=>['label'=>'Nama Lomba','type'=>'text'],'Penyelenggara'=>['label'=>'Penyelenggara','type'=>'text','nullable'=>true],'Tanggal_Mulai'=>['label'=>'Tanggal Mulai','type'=>'date','nullable'=>true],'Tanggal_Selesai'=>['label'=>'Tanggal Selesai','type'=>'date','nullable'=>true]]],
 'ruangan'=>['label'=>'Ruangan','pk'=>'ID_Ruang','auto'=>true,'fields'=>['Nama_Ruangan'=>['label'=>'Nama Ruangan','type'=>'text'],'Kode_Ruangan'=>['label'=>'Kode Ruangan','type'=>'text'],'Kapasitas'=>['label'=>'Kapasitas','type'=>'number'],'Lokasi'=>['label'=>'Lokasi','type'=>'text','nullable'=>true],'Status_Ruangan'=>['label'=>'Status Ruangan','type'=>'select','options'=>['Tersedia','Digunakan','Tidak Tersedia']]]],
 'topik_penelitian'=>['label'=>'Topik Penelitian','pk'=>'ID_Topik','auto'=>false,'fields'=>['ID_Topik'=>['label'=>'ID Topik','type'=>'number'],'Nama_Topik'=>['label'=>'Nama Topik','type'=>'text'],'Deskripsi'=>['label'=>'Deskripsi','type'=>'textarea']]],
 'role'=>['label'=>'Role','pk'=>'ID_Role','auto'=>true,'fields'=>['Nama_Role'=>['label'=>'Nama Role','type'=>'text'],'Deskripsi'=>['label'=>'Deskripsi','type'=>'textarea']]],
];
$table=$_GET['t']??'prodi'; if(!isset($master[$table])) $table='prodi';
$cfg=$master[$table]; $pk=$cfg['pk']; $action=$_GET['action']??'list'; $id=$_GET['id']??null; $error=''; $edit=[];
function masterUrl(string $t,string $a='list',?string $id=null): string { return 'master.php?t='.rawurlencode($t).'&action='.$a.($id!==null?'&id='.rawurlencode($id):''); }
if ($_SERVER['REQUEST_METHOD']==='POST') {
    verifikasiCsrf(); $act=$_POST['do']??''; $key=$_POST['table']??'';
    if(!isset($master[$key])) { http_response_code(400); exit('Tabel tidak diizinkan.'); }
    $c=$master[$key]; $pkey=$c['pk'];
    try {
        if($act==='save') {
            $vals=[]; $cols=[];
            foreach($c['fields'] as $col=>$f) {
                if($col===$pkey) continue;
                $v=trim((string)($_POST[$col]??''));
                if($v==='' && !empty($f['nullable'])) $v=null;
                elseif($v==='') throw new RuntimeException($f['label'].' wajib diisi.');
                if($v!==null && $f['type']==='number' && !preg_match('/^-?\d+$/',$v)) throw new RuntimeException($f['label'].' harus berupa angka.');
                if($v!==null && $f['type']==='select' && !in_array($v,$f['options'],true)) throw new RuntimeException('Pilihan '.$f['label'].' tidak valid.');
                $cols[]=$col; $vals[$col]=$v;
            }
            $editId=trim((string)($_POST['record_id']??''));
            if($editId!=='') {
                $sets=array_map(fn($x)=>"`$x`=?",$cols); $params=array_values($vals); $params[]=$editId;
                $st=$pdo->prepare('UPDATE `'.$key.'` SET '.implode(',',$sets).' WHERE `'.$pkey.'`=?'); $st->execute($params);
                flash('success','Data berhasil diperbarui.');
            } else {
                if(!$c['auto']) { $manualId=trim((string)($_POST[$pkey]??'')); if($manualId==='') throw new RuntimeException('ID wajib diisi.'); array_unshift($cols,$pkey); $vals=[$pkey=>$manualId]+$vals; }
                $marks=implode(',',array_fill(0,count($cols),'?')); $colSql=implode(',',array_map(fn($x)=>"`$x`",$cols));
                $st=$pdo->prepare('INSERT INTO `'.$key.'` ('.$colSql.') VALUES ('.$marks.')'); $st->execute(array_values($vals));
                flash('success','Data berhasil ditambahkan.');
            }
            header('Location: '.masterUrl($key)); exit;
        }
        if($act==='delete') {
            $record=trim((string)($_POST['record_id']??'')); if($record==='') throw new RuntimeException('ID data tidak valid.');
            $st=$pdo->prepare('DELETE FROM `'.$key.'` WHERE `'.$pkey.'`=?'); $st->execute([$record]);
            flash('success','Data berhasil dihapus.'); header('Location: '.masterUrl($key)); exit;
        }
    } catch(PDOException $ex) {
        $error=$ex->getCode()==='23000'?'Data tidak dapat disimpan/dihapus karena melanggar keunikan atau masih memiliki relasi dengan data lain.': 'Operasi database gagal. Periksa data yang dimasukkan.';
    } catch(RuntimeException $ex) { $error=$ex->getMessage(); }
}
if($action==='edit' && $id!==null) { $st=$pdo->prepare('SELECT * FROM `'.$table.'` WHERE `'.$pk.'`=?'); $st->execute([$id]); $edit=$st->fetch()?:[]; if(!$edit) $action='list'; }
$rows=$pdo->query('SELECT * FROM `'.$table.'` ORDER BY `'.$pk.'` DESC LIMIT 250')->fetchAll();
$judul='Data Master'; $menuAktif='data-master'; require __DIR__.'/includes/header.php';
?>
<div class="page-heading"><div><p class="eyebrow">PENGELOLAAN DATA</p><h1>Data Master</h1><p class="muted">Kelola referensi yang tersedia pada database. Penghapusan yang terikat foreign key akan ditolak oleh database.</p></div></div>
<?php if($error!==''):?><div class="alert error"><?=e($error)?></div><?php endif;?>
<div class="table-card" style="padding:18px;margin-bottom:18px"><form method="get" class="filter-form"><label for="t">Pilih data master</label><select id="t" name="t" onchange="this.form.submit()"><?php foreach($master as $k=>$v):?><option value="<?=e($k)?>" <?=$table===$k?'selected':''?>><?=e($v['label'])?></option><?php endforeach;?></select><noscript><button class="btn primary">Tampilkan</button></noscript></form></div>
<?php if($action==='add'||$action==='edit'):?>
<div class="table-card" style="padding:22px"><div class="section-heading"><h2><?=$action==='edit'?'Ubah':'Tambah'?> <?=e($cfg['label'])?></h2><a class="btn light" href="<?=e(masterUrl($table))?>">Kembali</a></div><form method="post"><input type="hidden" name="csrf_token" value="<?=e(csrfToken())?>"><input type="hidden" name="do" value="save"><input type="hidden" name="table" value="<?=e($table)?>"><input type="hidden" name="record_id" value="<?=e($edit[$pk]??'')?>">
<?php foreach($cfg['fields'] as $col=>$f): if($cfg['auto']&&$col===$pk)continue; if($col===$pk && $action==='edit')continue; $val=$edit[$col]??'';?><div class="form-group" style="margin:14px 0"><label for="f_<?=e($col)?>"><?=e($f['label'])?></label><?php if($f['type']==='textarea'):?><textarea id="f_<?=e($col)?>" name="<?=e($col)?>" rows="3" <?=empty($f['nullable'])?'required':''?>><?=e($val)?></textarea><?php elseif($f['type']==='select'):?><select id="f_<?=e($col)?>" name="<?=e($col)?>" required><?php foreach($f['options'] as $op):?><option value="<?=e($op)?>" <?=$val===$op?'selected':''?>><?=e($op)?></option><?php endforeach;?></select><?php else:?><input id="f_<?=e($col)?>" type="<?=e($f['type'])?>" name="<?=e($col)?>" value="<?=e($val)?>" <?=empty($f['nullable'])?'required':''?>><?php endif;?></div><?php endforeach;?>
<button class="btn primary" type="submit">Simpan</button> <a class="btn light" href="<?=e(masterUrl($table))?>">Batal</a></form></div>
<?php else:?>
<div class="section-heading"><h2><?=e($cfg['label'])?></h2><a class="btn primary" href="<?=e(masterUrl($table,'add'))?>">＋ Tambah Data</a></div>
<div class="table-card"><div class="table-wrap"><table><thead><tr><?php foreach(array_keys($cfg['fields']) as $col):?><th><?=e($col)?></th><?php endforeach;?><th>Aksi</th></tr></thead><tbody><?php if(!$rows):?><tr><td colspan="<?=count($cfg['fields'])+1?>" class="empty">Belum ada data.</td></tr><?php endif;?><?php foreach($rows as $r):?><tr><?php foreach(array_keys($cfg['fields']) as $col):?><td><?=e($r[$col]??'')?></td><?php endforeach;?><td><a class="btn light" href="<?=e(masterUrl($table,'edit',(string)$r[$pk]))?>">Edit</a> <form method="post" style="display:inline" onsubmit="return confirm('Hapus data ini? Data yang masih direlasikan tidak dapat dihapus.');"><input type="hidden" name="csrf_token" value="<?=e(csrfToken())?>"><input type="hidden" name="do" value="delete"><input type="hidden" name="table" value="<?=e($table)?>"><input type="hidden" name="record_id" value="<?=e($r[$pk])?>"><button class="btn danger" type="submit">Hapus</button></form></td></tr><?php endforeach;?></tbody></table></div><p class="muted" style="padding:12px 16px">Menampilkan maksimal 250 data terbaru berdasarkan primary key.</p></div>
<?php endif; require __DIR__.'/includes/footer.php'; ?>
