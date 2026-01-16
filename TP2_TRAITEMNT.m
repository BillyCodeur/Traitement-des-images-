%2.1 calcul TF
disque = CreateCircle(250,20);
disque = im2double(disque);
disque_TF = fft2(disque);
mod_disque = abs(disque_TF);
f=fftshift(mod_disque);
spectre_disque = log(1 + abs(f));
figure(1)
subplot(1,2,1)
imshow(disque)
title('disque r=20')
subplot(1,2,2)
imshow(spectre_disque,[])
title('le spectre du disque r=20')

disque2 = double(CreateCircle(250,50));
disque2_TF = fft2(disque2);
mod_disque1 = abs(disque2_TF);
spectre_disque1 = log(1 + abs(fftshift(mod_disque1)));
figure(2)
subplot(1,2,1)
imshow(disque2)
title('disque r=50')
subplot(1,2,2)
imshow(spectre_disque1,[])
title('le spectre du disque r=50')

disque3 = double(CreateCircle(250,100));
disque3_TF = fft2(disque3);
mod_disque3 = abs(disque3_TF);
spectre_disque3 = log(1 + abs(fftshift(mod_disque3)));
figure(3)
subplot(1,2,1)
imshow(disque3)
title('disque r=100')
subplot(1,2,2)
imshow(spectre_disque3,[])
title('le spectre du disque r=100')

g = CreateGauss(5, 0.1);
g_TF= fft2(double(g));
mod_g=abs(g_TF);
spectre_g = log(1 + abs(fftshift(mod_g)));
figure(4)
subplot(1,2,1)
mesh(g)
title('gaussienne var=0.1')
subplot(1,2,2)
imshow(spectre_g,[])
title('le spectre de la gaussienne var=0.1')

g1 = CreateGauss(20,10);
g1_TF= fft2(double(g1));
mod1_g=abs(g1_TF);
spectre1_g = log(1 + abs(fftshift(mod1_g)));
figure(5)
subplot(1,2,1)
mesh(g1)
title('gaussienne var=10')
subplot(1,2,2)
imshow(spectre1_g,[])
title('le spectre de la gaussienne var=10')
%plus on augmente la variance plus le spectre est concentré. var=0.1
%spectre trés large (beaucoup de haute fréquences), var=10 spectre
%concentré dans les basses fréquences. 


im1 = imread('barbara.pgm');
im1 = im2double(im1);
im1_TF = fft2(im1);
mod = abs(im1_TF);
im1_fft = abs(fftshift(mod));
spectre_im_barbara = log(1 + im1_fft);
figure(6)
imshow(spectre_im_barbara,[]);title('spectre image barbara')

%commentaire sur les spectres : on remarque que le centre du spectre (le
%point lumineux) correspond a la moyenne des intensités des pixeles, qui
%correspond aux basses fréquences. plus en s'éloigne du centre on retrouve les
%hautes fréquences.


%2.2 Influence du bruit
bruit = 0.2*randn(250,250);
disque_bruit = disque3+bruit;
disqueBr_TF= fft2(double(disque_bruit));
mod_disqueBr=fftshift((disqueBr_TF));
spectre_disqueBr = log(1 + mod_disqueBr);
figure(7)
subplot(1,2,1)
imshow(disque_bruit)
title('disque avec bruit')
subplot(1,2,2)
imshow(spectre_disqueBr,[])
title('spectre du disque avec bruit')

mask = CreateCircle(250,20);
TF_mask = mod_disqueBr .* mask ; 
disk_filtrer = ifft2(ifftshift(TF_mask));
figure(8)
subplot(2,1,1)
imshow(real(disk_filtrer),[])
title('spectre du disque aprés débruitage r=20')

mask1 = CreateCircle(250,40);
TF_mask1 = mod_disqueBr .* mask1 ; 
disk_filtrer1 = ifft2(ifftshift(TF_mask1));
subplot(2,1,2)
imshow(real(disk_filtrer1),[])
title('spectre du disque aprés débruitage r=40')

bruit1 = 0.2*randn(512,512);
barbara_bruit = im1+bruit1;
barbaraBr_TF= fft2(double(barbara_bruit));
mod_barbaraBr=fftshift((barbaraBr_TF));
spectre_barbaraBr = log(1 + mod_barbaraBr);
figure(9)
subplot(1,2,1)
imshow(barbara_bruit)
title('barbara avec bruit')
subplot(1,2,2)
imshow(spectre_barbaraBr,[])
title('spectre de barabara avec bruit')

mask2 = CreateCircle(512,20);
TF_mask2 = mod_barbaraBr .* mask2 ; 
barabara_filtrer = ifft2(ifftshift(TF_mask2));
figure(10)
subplot(2,1,1)
imshow(real(barabara_filtrer),[])
title('spectre de barabara aprés débruitage r=20')

mask3 = CreateCircle(512,40);
TF_mask3 = mod_barbaraBr .* mask3 ; 
barbara_filtrer1 = ifft2(ifftshift(TF_mask3));
subplot(2,1,2)
imshow(real(barbara_filtrer1),[])
title('spectre de barbara aprés débruitage r=40')

%2.3 Filtrage dans le domaine fréquentiel
disque = CreateCircle(250,20);
disque = im2double(disque);
disque_TF = fft2(disque);
mod_disque = disque_TF;
f=fftshift(mod_disque);

kernel = 1-CreateCircle(250,5);
TF_kernel = f .* kernel ; 
disk_filtrer2 = ifft2(ifftshift(TF_kernel));
figure(11)
subplot(2,1,1)
imshow(real(disk_filtrer2),[])
title('spectre du disque aprés débruitage r=5')

kernel2 = 1-CreateCircle(250,20);
TF_kernel = f .* kernel2 ; 
disk_filtrer3 = ifft2(ifftshift(TF_kernel));
subplot(2,1,2)
imshow(real(disk_filtrer3),[])
title('spectre du disque aprés débruitage r=20')
%2.4 importance de la phase
im2 = imread('lena.pgm');
im2_resized = imresize(im2, size(im1));
im2 = im2double(im2_resized);
im2_TF = fft2(im2_resized);
mod2 = abs(im2_TF);
phase2 = angle(im2_TF);
im2_fft = abs(fftshift(mod2));
spectre_im_lena = log(1 + im2_fft);
figure(12)
subplot(1,2,1)
imshow(spectre_im_lena,[])
title('le spectre de l image lena')
subplot(1,2,2)
imshow(phase2,[])
title('la phase de l image lena')

im_comp=mod.*exp(1i*phase2);
recons1= ifft2(im_comp); 
figure(13)
subplot(1,2,1)
imshow(real(recons1), [])
im_comp2=mod2.*exp(1i*phase);
recons2 = ifft2(im_comp2);
subplot(1,2,2)
imshow(real(recons2), [])

%3 Correction des d�fauts
im_diag = imread('diagonale.png');
diag_TF = fft2(double(im_diag));
phase_diag = angle(diag_TF);
mod_diag=abs(diag_TF);
spectre_diag = log(1 + abs(fftshift(mod_diag)));

im_lena = imread('lena2.png');
lena2_TF = fft2(double(im_lena));
mod_lena2=abs(lena2_TF);
phase_lena2 = angle(lena2_TF);
spectre_lena2 = log(1 + abs(fftshift(mod_lena2)));
figure(13)
subplot(1,2,1)
imshow(spectre_diag,[])
title('spectre de l image diagonal')
subplot(1,2,2)
imshow(spectre_lena2,[])
title('le spectre de l image lena')
spectre_combine = spectre_lena2 + (0.2.*spectre_diag);
figure(14)
imshow(spectre_combine,[])
title('spectre combin�')
reconstit = lena2_TF + (0.2*diag_TF);
img_reconstit = ifft2(reconstit);
figure(11)
imshow(real(img_reconstit),[])
title('image reconstitu� du spectre combin�')

noyau1 = 1-CreateCircle(256,100);
TF_noyau1 = reconstit .* noyau1 ; 
comb_filtrer2 = ifft2(ifftshift(TF_noyau1));
figure(12)
imshow(real(comb_filtrer2),[])
title('image combin� apr�s filtrage')