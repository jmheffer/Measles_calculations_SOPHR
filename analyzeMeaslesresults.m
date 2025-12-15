%load measlesLHSresultsNEW.mat
load measlesLHSBETTERNALLPresultsNEW.mat
figure(100)
clf;
numruns=length(goodsimindexarray);

Tarray=tarray(1:2000,1);
Yarray=Yarray(1:2000,:);
Ywarray=Ywarray(1:2000,:);
Rarray=Rarray(1:2000,:);
Rwarray=Rwarray(1:2000,:);

S0=Sarray(1,:);
W0=Warray(1,:);
V0=Varray(1,:);


goodindexarray=[];
peaksizearray=[];
peaktimearray=[];
Rarrayindex=[];
j=1;
for i=1:numruns
    if Rarray(end,i)+Rwarray(end,i)<=2000
        [iapks, ialocs]= findpeaks(Yarray(:,i),'MINPEAKDISTANCE',40,'MINPEAKHEIGHT',1);
        if length(ialocs)==1
            if (tarray(ialocs)<=1) && (tarray(ialocs)>=0) 
                Rarrayindex(j)=i;
                goodindexarray(j) = goodsimindexarray(i);
                peaksizearray(j) = iapks;
                peaktimearray(j) = tarray(ialocs);

%                 figure(100)
%                 subplot(2,2,1)
%                 plot(Tarray,Yarray(:,i))
%                 hold on;
%                 subplot(2,2,2)
%                 plot(Tarray,Ywarray(:,i))
%                 hold on;
%                 subplot(2,2,3)
%                 plot(Tarray,Rarray(:,i))
%                 hold on;
%                 subplot(2,2,4)
%                 plot(Tarray,Rwarray(:,i))
%                 hold on;

                j=j+1;

            end
        end
    end
end
anne1=[mean(peaksizearray), mean(peaktimearray),mean(Rarray(end,Rarrayindex)),mean(Rwarray(end,Rarrayindex)),mean(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    std(peaksizearray), std(peaktimearray),std(Rarray(end,Rarrayindex)),std(Rwarray(end,Rarrayindex)),std(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    min(peaksizearray), min(peaktimearray),min(Rarray(end,Rarrayindex)),min(Rwarray(end,Rarrayindex)),min(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    max(peaksizearray), max(peaktimearray),max(Rarray(end,Rarrayindex)),max(Rwarray(end,Rarrayindex)),max(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));]
paul1=LHSmatrix(goodindexarray,:);
jane1=[mean(paul1),mean(S0(Rarrayindex)),mean(W0(Rarrayindex)),mean(V0(Rarrayindex)),mean(Rc(goodindexarray));
    std(paul1),std(S0(Rarrayindex)),std(W0(Rarrayindex)),std(V0(Rarrayindex)),std(Rc(goodindexarray));
    min(paul1),min(S0(Rarrayindex)),min(W0(Rarrayindex)),min(V0(Rarrayindex)),min(Rc(goodindexarray));
    max(paul1),max(S0(Rarrayindex)),max(W0(Rarrayindex)),max(V0(Rarrayindex)),max(Rc(goodindexarray))]

foot1=[anne1,jane1]

derek=Rarray(:,Rarrayindex) + Rwarray(:,Rarrayindex);
perrin=Yarray(:,Rarrayindex) + Ywarray(:,Rarrayindex);
figure(101)
clf;
subplot(2,1,1)
plot(Tarray,perrin)
hold on;
plot(Tarray,mean(perrin'),'k')
subplot(2,1,2)
plot(Tarray,derek)
hold on;
plot(Tarray,mean(derek'),'k')






goodindexarray=[];
peaksizearray=[];
peaktimearray=[];
Rarrayindex=[];
j=1;
for i=1:numruns
    if Rarray(end,i)+Rwarray(end,i)<=1500
        [iapks, ialocs]= findpeaks(Yarray(:,i),'MINPEAKDISTANCE',40,'MINPEAKHEIGHT',1);
        if length(ialocs)==1
            if (tarray(ialocs)<=1) && (tarray(ialocs)>=0) 
                Rarrayindex(j)=i;
                goodindexarray(j) = goodsimindexarray(i);
                peaksizearray(j) = iapks;
                peaktimearray(j) = tarray(ialocs);

%                 figure(100)
%                 subplot(2,2,1)
%                 plot(Tarray,Yarray(:,i))
%                 hold on;
%                 subplot(2,2,2)
%                 plot(Tarray,Ywarray(:,i))
%                 hold on;
%                 subplot(2,2,3)
%                 plot(Tarray,Rarray(:,i))
%                 hold on;
%                 subplot(2,2,4)
%                 plot(Tarray,Rwarray(:,i))
%                 hold on;

                j=j+1;

            end
        end
    end
end
anne2=[mean(peaksizearray), mean(peaktimearray),mean(Rarray(end,Rarrayindex)),mean(Rwarray(end,Rarrayindex)),mean(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    std(peaksizearray), std(peaktimearray),std(Rarray(end,Rarrayindex)),std(Rwarray(end,Rarrayindex)),std(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    min(peaksizearray), min(peaktimearray),min(Rarray(end,Rarrayindex)),min(Rwarray(end,Rarrayindex)),min(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    max(peaksizearray), max(peaktimearray),max(Rarray(end,Rarrayindex)),max(Rwarray(end,Rarrayindex)),max(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));]
paul2=LHSmatrix(goodindexarray,:);
jane2=[mean(paul2),mean(S0(Rarrayindex)),mean(W0(Rarrayindex)),mean(V0(Rarrayindex)),mean(Rc(goodindexarray));
    std(paul2),std(S0(Rarrayindex)),std(W0(Rarrayindex)),std(V0(Rarrayindex)),std(Rc(goodindexarray));
    min(paul2),min(S0(Rarrayindex)),min(W0(Rarrayindex)),min(V0(Rarrayindex)),min(Rc(goodindexarray));
    max(paul2),max(S0(Rarrayindex)),max(W0(Rarrayindex)),max(V0(Rarrayindex)),max(Rc(goodindexarray))]

%[jane2,anne2]
foot2=[anne2,jane2]

derek=Rarray(:,Rarrayindex) + Rwarray(:,Rarrayindex);
perrin=Yarray(:,Rarrayindex) + Ywarray(:,Rarrayindex);
figure(101)
clf;
subplot(2,1,1)
plot(Tarray,perrin)
hold on;
plot(Tarray,mean(perrin'),'k')
subplot(2,1,2)
plot(Tarray,derek)
hold on;
plot(Tarray,mean(derek'),'k')






goodindexarray=[];
peaksizearray=[];
peaktimearray=[];
Rarrayindex=[];
j=1;
for i=1:numruns
    if Rarray(end,i)+Rwarray(end,i)<=1000
        [iapks, ialocs]= findpeaks(Yarray(:,i),'MINPEAKDISTANCE',40,'MINPEAKHEIGHT',1);
        if length(ialocs)==1
            if (tarray(ialocs)<=1) && (tarray(ialocs)>=0) 
                Rarrayindex(j)=i;
                goodindexarray(j) = goodsimindexarray(i);
                peaksizearray(j) = iapks;
                peaktimearray(j) = tarray(ialocs);

%                 figure(100)
%                 subplot(2,2,1)
%                 plot(Tarray,Yarray(:,i))
%                 hold on;
%                 subplot(2,2,2)
%                 plot(Tarray,Ywarray(:,i))
%                 hold on;
%                 subplot(2,2,3)
%                 plot(Tarray,Rarray(:,i))
%                 hold on;
%                 subplot(2,2,4)
%                 plot(Tarray,Rwarray(:,i))
%                 hold on;

                j=j+1;

            end
        end
    end
end
anne3=[mean(peaksizearray), mean(peaktimearray),mean(Rarray(end,Rarrayindex)),mean(Rwarray(end,Rarrayindex)),mean(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    std(peaksizearray), std(peaktimearray),std(Rarray(end,Rarrayindex)),std(Rwarray(end,Rarrayindex)),std(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    min(peaksizearray), min(peaktimearray),min(Rarray(end,Rarrayindex)),min(Rwarray(end,Rarrayindex)),min(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));
    max(peaksizearray), max(peaktimearray),max(Rarray(end,Rarrayindex)),max(Rwarray(end,Rarrayindex)),max(Rwarray(end,Rarrayindex)+Rarray(end,Rarrayindex));]
paul3=LHSmatrix(goodindexarray,:);
jane3=[mean(paul3),mean(S0(Rarrayindex)),mean(W0(Rarrayindex)),mean(V0(Rarrayindex)),mean(Rc(goodindexarray));
    std(paul3),std(S0(Rarrayindex)),std(W0(Rarrayindex)),std(V0(Rarrayindex)),std(Rc(goodindexarray));
    min(paul3),min(S0(Rarrayindex)),min(W0(Rarrayindex)),min(V0(Rarrayindex)),min(Rc(goodindexarray));
    max(paul3),max(S0(Rarrayindex)),max(W0(Rarrayindex)),max(V0(Rarrayindex)),max(Rc(goodindexarray))]

%[jane3,anne3]
foot3=[anne3,jane3]

derek=Rarray(:,Rarrayindex) + Rwarray(:,Rarrayindex);
perrin=Yarray(:,Rarrayindex) + Ywarray(:,Rarrayindex);
figure(101)
clf;
subplot(2,1,1)
plot(Tarray,perrin)
hold on;
plot(Tarray,mean(perrin'),'k')
subplot(2,1,2)
plot(Tarray,derek)
hold on;
plot(Tarray,mean(derek'),'k')