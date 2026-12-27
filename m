Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395323;
	b=X910AGb/jOTWmR165dT5RFKE2gyYXj060IhuOZ2dVdhgDYc1+ocoL0D8opeCMOqC5d+5
	 bob6JZMhK1uPgFXo8/3ML3qzFN9NKtgHScAA78WEgvhDNlAW07PxZIuqYEupimGQusCTU
	 Y28YHeCwzclvH9GydeuzBBtlaqcA+BVpOw7LqaEzPlYlp0Jwd8pCjJP0Lm7zy0/O9mdST
	 TJIrcVhmphyxW1bzMF83Qh0qwwLYvT2tR6GP1VL/5Yt33bKsumoMNGLtpr5jyMoJ7u8rG
	 QsNPj32QJs0f/G4JC+rvhiowBliFxK3onnL+KIhi6mpV1SWP+I7CL2EPzf9+4MWm8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395323;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:
	 Message-Id:Content-Type:Mime-Version:Subject:Date:In-Reply-To:Cc:To:
	 References:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=7PC046ORNuM5DZqg9tDE7/Z8iJTMsW7kpZS00oCwnfg=;
	b=Kw47kuTRrlfA55diw5U0twELB6mOhhrFiyO4OJ51GTLsSIQv2Avgul1lYYiMVn31Pc/z
	 ISENSytDPbINjaNPf+9dUzGrOv8FsfTBDvNQrZPVoJP32ZUqMVR2A6PXZLNM+OIO5cqgH
	 9HKB69jKihBdfF2vnLpazOs3wmzQLGTgMecTRZjRdINH7Fjr8GAsKSdsc6tsFlKuPoqeW
	 Ls5UCTytxad8CshhhLvgypFFOci9KBKC4D9qAEIuvXXbmfrK26VSo0+jINOE0lRX+GQOl
	 i8xamjIzCpsmvBNn5WFytyZNlqZKhkSbOKijlX2/8FoYlYKLOdg6vX7V2aiGEYCDS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=RtPJfJjF;
	arc=none smtp.remote-ip=57.103.78.211
Received: from outbound.st.icloud.com (st-2004f-snip4-11.eps.apple.com [57.103.78.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C7F606A322
	for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 18:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C7F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=RtPJfJjF
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-9 (Postfix) with ESMTPS id 62DF018001B1;
	Sun, 27 Dec 2026 18:15:19 +0000 (UTC)
X-ICL-RepId: 01a2b8b6-d425-7641-b47a-4719d74720de
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798395321; x=1829931321; bh=7PC046ORNuM5DZqg9tDE7/Z8iJTMsW7kpZS00oCwnfg=; h=From:Message-Id:Content-Type:Mime-Version:Subject:Date:To:x-icloud-hme; b=RtPJfJjFvIgtrNTJNz/w/3e4Y1N636oXHPza9f+89LosC6sRNcTXRsbmD5KGM66vSbkqx9arIHERM7MaXWRLJYqvZQEWFMnWV8GsxINS6JYsvR1tg8p5RfSCKoH/QqAmD2UI0zSbSi9fprSxPDHuAmMjtuaZMuOwNCBa1CNlACdbShqoE97i//pPxIT/H6+3VtDuUc+iHmS45/TEBAfPZ2M4TiIZvzEprOFyPLx4xYPafHo7an280iwor5IMc7yRKUDoDCTxm+yzd8DK/6Tpxrikinn+baP7IoXs4eZ8OGWBWgIEEBpAt8oIyqNKaqRJnCQ/7753k3uYz5qSNzT7Rg==
Received: from smtpclient.apple (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-9 (Postfix) with ESMTPSA id 58C311800200;
	Sun, 27 Dec 2026 18:15:18 +0000 (UTC)
From: dominik.a.frisch@icloud.com
Message-Id: <65DD2EE1-566C-4D14-BDDF-F1C55912FB40@icloud.com>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_27AADE56-E506-4F59-8D8E-5A5099CDF7A6"
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] io_uring/net: keep waiting when a connect retry gets
 -EALREADY
Date: Sun, 27 Dec 2026 19:15:06 +0100
In-Reply-To: <20261227180545.76213-1-dominik.a.frisch@icloud.com>
Cc: io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Jens Axboe <axboe@kernel.dk>
References: <20261227180545.76213-1-dominik.a.frisch@icloud.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfX4cA/ZnYJARmh
 WEtgZcJIh0f/XlptQ7tIiwV4ZiofEiNNLcQWXgKLy6WlJUvNt+8UWOg89aXdEpgVcZBb7FNtMkC
 ZXMfpQW+RseL7htm/552mRr06yTJsPxpgZjUBvx8epNHfhBFn/3wgAOTbbdvAnkmmTfKxtjDeZf
 GGwU1rcs5xUdI3p3q4+ov/oXhgCB3wEH/XCMh7kRglHXLpSHosOhVEx3+lLAfzzIsXMQoJh1rjd
 xsz+8xx83UWVvEO3Ud6zitJlbKw9Yza4h+SU2bt/tYS10gsSvGY3rjpNWeGdom35LHLb4Fjgpre
 tph4HhrkZbh0DIclv3tnKjVB7OeOEWJwF1eKBjVNaZGFg+kvfNwW6gehAqHJvo=
X-Proofpoint-ORIG-GUID: _1xFOwoITmqZsKeaWK6Q5-chtVi8TpzU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfX8Je9GNTl4St3
 /Klrr+CvIkdBa5E3tKe/HFqGYF8v9PmhTFSr8frN4eMIaLtbH33PcfBTwkEDJJ64xaRk8yCdo1Q
 ySgL6x0MzR+T8X7tmHRrbZt1DeyMpus=
X-Proofpoint-GUID: _1xFOwoITmqZsKeaWK6Q5-chtVi8TpzU
X-Authority-Info-Out: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b3155b7
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=LARLWQ_3gZdgqLtsqUzo:22 a=2IuCkghChJ_8qUNiVmMA:9 a=CjuIK1q_8ugA:10
 a=nKw9pFFl270dQlkhYI8A:9 a=JMNH9X61SiQA:10
X-JNJ: AAAAAAABJUUXqr6PZjeoooJuFv3rNIbn0OfodulUuOKcwrcfIdJZ2OGmMaD2WO0C0Hw3R/
 eOjPS/Kx+FgYNQbmMmvCR/ft6Q+jhqHTIl0UjsgPGsv2qs6uazKspYclN7yNLtyu5qcUUZ
 qAySgdreNfAWJ1hGfQJ3sGC+1XzrdisSrF8SJz2MMhz9N7meqJEuaqa5vQp2vvoCKLNPHn
 C0+E4ZDDj55VHL3mPNX+jzl/Xh/4/FLj4tufdW6reM0BWG9Iq+IcU06taFkLVV3h5nnwAj
 gOqVcfpz/88TF0pDiMkm1PF5pSAtLyQnvXu6alhdltfyBukJw7ljvRsOud9FA46tbD7sJg
 0rtzJlpl1TTKabsBsX/+hDZyYjN6m4OAkvBopg3iVOtWUqihGiKh5D1Y5lmJQHSya1rF36
 Era1lF3xCvcC1oBBUfssrEVS7lX+lG5VMUPR37k5cORCymiZMtEJ3nPpdkeh3LNERsQ3Sk
 hvnzD2LaDzHe5FFzjHWFP/d1YADIJ0s1YJOKKeT/kSo7+uAQ2BnzJYpHvsR0++O1X0niop
 V5X3Ucdt1Vs90kEcYgebGBtCAQHf1Mxnt65tVuno+BDuir4NmhKpR9huvw2+kdEED3g35U
 26yzoWoBqRvd5SVME9ibw0C0Ii5g22zgAquZKgIpuYLMcgIlWs1eKG13J8SEfxFES8B7cW
 vbVNiWlEisksYI8/qn4jkqLWmaLE+VAO6i60GIH2tWb6qjVRb2DPERTwNyxxxh57DuaXMl
 1aKbwX3ddROZgywOcPWWAPp8RfcT48nav1jodioLCK7oS4ijzgXt8G6XRW7iNF07zAohxG
 494bB3Y2nszJsDuYmWxXJzmg38XUMnBGN+ap7M4JTrnWs6wmNVLtrT6+PpUY8y51JM+038
 uGnR6uCi9EFOUQSgme2HT1L0SeeInWDVqLWUTmITJedv/N3z7NShaQikvI2Ppeg/4EEjMm
 NSeTkQnaFWttF3eK+U1vbeQsqiHGupS7ofLF9iNRMjDOG6/rf/YJLQO3cqUDuw9/YuRkjq
 kJMjrzRf3aq1CME0cKhiXpKphwP1G/iZJexvXoLYRV6ELnjMaCgi2TbMuAnIeAdsCBWqWI
 ZqtfcSdjehQouNa4aW29bn2SVVJKF++E+p0diokgRgVQkEgkS5gKTKz4xtH+m973tkzn8B
 3XOdWHtgNp+wCUG7p+duG5wmS98FIvUtA5hZgxVpVDr9smA1s=


--Apple-Mail=_27AADE56-E506-4F59-8D8E-5A5099CDF7A6
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

The test program is attached. It needs the vsock_loopback module:

    gcc -O2 vsock-connect.c -o vsock-connect
    ./vsock-connect 2000 4

It runs 4 processes with 2000 connects each, first through io_uring and
then with epoll for comparison, and counts the connects that fail with
-EALREADY.

--Apple-Mail=_27AADE56-E506-4F59-8D8E-5A5099CDF7A6
Content-Disposition: attachment;
	filename=vsock-connect.c
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="vsock-connect.c"
Content-Transfer-Encoding: 7bit

// Build: gcc -O2 vsock-connect.c -o vsock-connect
// Needs vsock_loopback. Usage: ./vsock-connect 2000 4 (connects per process, processes)
// io_uring vsock connect: count EALREADY, then see whether that connect finishes anyway.
#define _GNU_SOURCE
#include <errno.h>
#include <linux/io_uring.h>
#include <linux/vm_sockets.h>
#include <poll.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/epoll.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <unistd.h>
static void die(const char*s){perror(s);exit(2);}
static int run(int use_epoll,int n){
  struct io_uring_params p={0}; int r=syscall(SYS_io_uring_setup,4,&p); if(r<0)die("setup");
  char*q=mmap(0,p.sq_off.array+4*p.sq_entries+p.cq_entries*32+4096,PROT_READ|PROT_WRITE,MAP_SHARED|MAP_POPULATE,r,IORING_OFF_SQ_RING); if(q==MAP_FAILED)die("mmap");
  struct io_uring_sqe*s=mmap(0,4*sizeof*s,PROT_READ|PROT_WRITE,MAP_SHARED,r,IORING_OFF_SQES); if(s==MAP_FAILED)die("sqes");
  unsigned*tail=(void*)(q+p.sq_off.tail),*arr=(void*)(q+p.sq_off.array),mask=*(unsigned*)(q+p.sq_off.ring_mask);
  unsigned*ch=(void*)(q+p.cq_off.head),cm=*(unsigned*)(q+p.cq_off.ring_mask); struct io_uring_cqe*c=(void*)(q+p.cq_off.cqes);
  int bad=0,later=0,other=0;
  for(int i=0;i<n;i++){
    int l=socket(AF_VSOCK,SOCK_STREAM|SOCK_CLOEXEC,0),k=socket(AF_VSOCK,SOCK_STREAM|SOCK_NONBLOCK,0);
    struct sockaddr_vm a={.svm_family=AF_VSOCK,.svm_cid=1,.svm_port=VMADDR_PORT_ANY}; socklen_t al=sizeof a;
    if(bind(l,(void*)&a,sizeof a)||getsockname(l,(void*)&a,&al)||listen(l,4))die("listen");
    int res;
    if(use_epoll){
      int e=epoll_create1(0); struct epoll_event ev={.events=EPOLLOUT}; epoll_ctl(e,EPOLL_CTL_ADD,k,&ev);
      res=connect(k,(void*)&a,sizeof a)?-errno:0;
      if(res==-EINPROGRESS){ epoll_wait(e,&ev,1,-1); struct sockaddr_vm b; al=sizeof b; res=getpeername(k,(void*)&b,&al)?-errno:0; }
      close(e);
    } else {
      unsigned t=*tail,x=t&mask; memset(&s[x],0,sizeof*s); s[x].opcode=IORING_OP_CONNECT; s[x].fd=k; s[x].addr=(unsigned long)&a; s[x].off=sizeof a; arr[x]=x;
      __atomic_store_n(tail,t+1,__ATOMIC_RELEASE);
      if(syscall(SYS_io_uring_enter,r,1,1,IORING_ENTER_GETEVENTS,0,0)<0)die("enter");
      res=c[*ch&cm].res; __atomic_store_n(ch,*ch+1,__ATOMIC_RELEASE);
    }
    if(res==-EALREADY){ bad++; struct pollfd f={k,POLLOUT,0}; poll(&f,1,2000); struct sockaddr_vm b; al=sizeof b; if(!getpeername(k,(void*)&b,&al)&&b.svm_port==a.svm_port)later++; }
    else if(res)other++;
    close(k);close(l);
  }
  printf("%s: %d connects, %d EALREADY (%d of them connected afterwards), %d other\n",use_epoll?"epoll":"io_uring",n,bad,later,other); return 0;
}
int main(int c,char**v){int n=atoi(v[1]),j=atoi(v[2]); for(int e=0;e<2;e++){ for(int i=0;i<j;i++) if(!fork()) {run(e,n);fflush(stdout);_exit(0);} while(wait(0)>0); }}

--Apple-Mail=_27AADE56-E506-4F59-8D8E-5A5099CDF7A6--
