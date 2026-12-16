Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389316;
	b=WbWJxZ7q6CpC66RlIdzYo5WSDPebh7xFfKrRaOslqU4REPUWPeshquUNRm+8xjxpW1e7
	 5Z1vLPEzZgv9mfjUGak2q375f7WfTvW+FVKblsjzZLfhAKJb75aK6ys+5zxWmT9kg7Jtc
	 x74AsH61e1zxYBAsMyoRFeaxqnEua1FS+MGLyonZWRVS609vDLzkjAYoJ3fy2uEhLhxrQ
	 dkUhllbH7iBZZ5FieCXm3MrB/kMThByx4J2/x05LfLRSoviJ59PlA40yO0brldb0j8hGE
	 9Ac3jeY+DWq2c7x3egfe/ZRXvMAC0yLiuuzfGOK7okn4Ju9E7xIdiXzB+zXeyZYTK2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=86nNVNX7viDP3p2nA4LCHbpltSWZA/dertByjZ+G+Cs=;
	b=lNgo2/FMPHv3B3ZQ+mA+m14vzyVhNGwQK2zK5xAIa8vYpKbBkCy/uTCAe8xQw73Wg080
	 CV5dGL+K20zFbge7ODSj31QhqJGge2IqLJM/B8ff71n1f/Fo3xunpBDCTc/B5tMMx760O
	 YGZ0FsDwxjJrjMIj15lHGZb22dwxCFoGci6Z7iyp3Wed846D32lzFCE4CtAWXHeJlbiBz
	 +v3KgJvvu3I0j9MiyO5Qw3/O6gaziFbiv+tePeNejLfzSmUtayVpVxpa7wgeEig9F4iHa
	 efuMaJB+Cvw7rblgL2VW/qdZkg82YWBWU+77ix9FMBgHk5D/4Do29KwaAo00veCVo1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=x6DDUzGB;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8ADF606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 02:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8ADF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=x6DDUzGB
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1460188a91.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797389315; x=1797994115; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=86nNVNX7viDP3p2nA4LCHbpltSWZA/dertByjZ+G+Cs=;
        b=x6DDUzGB5g7PKOE4tJFJS+C8fdNi9NqQYughhvwFWn04KeoQ+UxeeNtKwGFCktjjpk
         5KKVhpphfeOGCLNVAjX/nWxJNnZJD/DF58Wa7kmhDzui53lsLvEpcQegmAUwQCyMds+8
         ZoGG2hVW3JAwgIs+i+bZIFcoF3tFU14zmpN4337n9BEQolWcXU906tjWJorQ22Mj9OZT
         joETm2YxeUhyBOQGKh+8bDjdSgj0QTzDKX3j4Zl6KMfZbsR8TshPOCjx89E/4Z9SVMKW
         nOsPEFYd8L7pEb73YtNc3SbPt2//MoRRg7xlxPwIcmTOha0Cy3NmURN/dquWrrXxEBui
         G5gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797389315; x=1797994115;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=86nNVNX7viDP3p2nA4LCHbpltSWZA/dertByjZ+G+Cs=;
        b=XkZ0CG49WUO8ACt4iDL9c1PKmZP2jKkn3iey4Pr7CnlkmET0i33tF2/cjVjomvJ6GW
         N7grnDDqMtfTK3A3LeayyP0w+IsRLU0eAb3ZgK2dFVQlH3CDJPj3BmOXlV+WIOlDivFa
         dnKeDqPwtP+FPYV0X1x2JtCoEEe3ft2t/kMunvVBoQmyZe9a8aXPdOzuEUBifhtC7Hqb
         qaYRjPltDyi+67nY0DSEzY6K0bBzbGQdp9I1yEY2ACwFOdA0CXbeV+4vwOq5wO5wswKO
         iiyI79hfw1ZZ7GUF61KtxsSFDjiwdtjuVPKsq+BYN9cBfQNvqOjdONZyaSxliFXgReHe
         +m/w==
X-Forwarded-Encrypted: i=1; AL+hErEsYjBcR0UIq4yqczQhzsIxC8wXkV+d5eXyjCdoP38DN9dV4NsolHjb4xoF5vtZQxta4FA5nRHLrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEoDSit4feZ1Tjpi33zxXuNGtpzsrR6XMaiH0ZyNK/v+aM78Mos
	YIzRmsRUOoLCwHQNFTweeIGZaDaboP6xSJpJaZNpset7zYiLQTujDZ3BFgmHueuPWkdOhiq7yGl
	QYlP9
X-Gm-Gg: AZFdTZeniGgDTExqGvLfDAt/w0WN5N07yGI4OK4S32ZQfzVaFZcFWOxq3TeLmcC+eBG
	Xejm79lsFkNoaRpistqeoGK0rjmUV1YdWujei9TnNPmjkszSXBq0yvy+ty6gEXo3d3+qLJLhB/J
	v/6v2hZ6bDZaqGTHRjO0LjEf/dxjOSALALUM03j8Ana3tzvFth7RKyaRLVRXjhBFqtM1qyN+Hdt
	JuipcWSrV0SiqagmvlKAf49TmCreAc0ZLIBnCtAq+Nu/eQ/muq2abMpZnubtAUfZQRqt3suJhNi
	bA6YA+AstF6ZxKHL7f+eqD6LaTrxkDljOnutzJzZ3IanWu59xbBDHhC6fXnmcbipiF5C/oOQgeg
	gN5Fv9T4qwMYKmh7x35OgZYJywjQdO5keYVnPyd2mmvc0ZCGWyJqVrAyNdb83i2Ih6mLN9cJVY/
	zZpUlm151cWMtMm6G6UaK8u7aYMFP7l7IaYskCNBqwtaC9T2j5Q70DGaeWb73SGyebKuEWnJ7As
	/ucuSXEi0wKofWMmMv+k4zdAU8kZBtGDbGehroZ0LUmGkLBROyXoFSUsJfp+/xF9sNKteZ1OEid
	qE/xc+CE/YtgRBZqo3SwOMPvz4Ue9gGGoYhoF2OX5XWSAxWC2mn2Ed/9I9+lGokv2E0gjxIXaWT
	q+WRrxmRfCDxD6cVRgiYRxx2T8Sa1h4oJVHufgDGFuk5TL90b4ikXRUS9xCq3OXOA9X9KfA==
X-Received: by 2002:a17:90b:3b8a:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b94d0f9e70mr327369a91.20.1797389315095;
        Tue, 15 Dec 2026 18:48:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm6891648a91.15.2026.12.15.18.48.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:48:34 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------w6AEurlbUcSmlpNXCIQ0Af5v"
Message-ID: <14bc39d0-c283-4170-9256-7c496af9c678@kernel.dk>
Date: Tue, 15 Dec 2026 19:48:33 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] test: add BPF event loop timeout test
To: miolini@gmail.com
Cc: asml.silence@gmail.com, io-uring@vger.kernel.org
References: <20261216015835.77852-1-miolini@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261216015835.77852-1-miolini@gmail.com>

This is a multi-part message in MIME format.
--------------w6AEurlbUcSmlpNXCIQ0Af5v
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied:  cleanly to liburing master 26a29cecc4fe
Build:    clean, no warnings (BPF skeleton and bpf_loop_timeout.tt)
Tests:    full suite, patched vs master, on axboe/for-next 6bb041dd7aee
          (7.4.0-rc6+), two configs: config-7.2 as usual, and the same
          plus DEBUG_INFO_BTF so the BPF tests really run. Failure sets
          are identical between master and patched on both kernels
          (cbpf_filter, read-mshot, read-mshot-fuse, ringbuf-read,
          send-zerocopy, timestamp, vec-regbuf; iowait on the non-BTF
          boot of both; napi-test timeout). No regressions.
Kernel:   goes with "[RFC PATCH v2] io_uring/loop: add timeout support
          for BPF event loops"
          <20261215234658.46299-2-miolini@gmail.com>, which is
          already in for-next as c4d70ebc3d91.
Verdict:  has issues, one real bug in the test; fixup attached

The new test, run on its own 20 times on each kernel:
- for-next + BTF: 20/20 pass
- for-next + BTF with c4d70ebc3d91 reverted: 20/20 skip (the verifier
  rejects the write to lp->flags, load fails -EACCES)
- for-next, no BTF: 20/20 skip (-ESRCH)

[PATCH] test: add BPF event loop timeout test

> +static uint64_t mono_ns(void)
> +{
> +	struct timespec ts;
> +
> +	clock_gettime(CLOCK_MONOTONIC, &ts);
...
> +	skel->bss->cfg_timeout_ns = t0 + 50000000ULL;

The deadlines are computed from userspace CLOCK_MONOTONIC, but the
kernel compares timeout_ns against io_get_time(), i.e. ktime_get(): host
monotonic time, without the time namespace offset. The kernel commit
says so itself ("host time, matching bpf_ktime_get_*()"). Run inside a
time namespace (containers, CRIU), the deadlines are off by the
namespace offset.

Confirmed in the guest:

  unshare -T -f --monotonic -1 bpf_loop_timeout.tt
  abs future failed: ret=0 wait_res=-62 dt=0ms     (3/3 runs fail)

  unshare -T -f --monotonic 2 bpf_loop_timeout.tt
  passes, but takes 4.1s instead of 0.13s          (3/3 runs)

A large positive offset makes it sit for that long, twice. The fix is to
compute the deadlines in the BPF program with bpf_ktime_get_ns(), which
is on the same clock as the kernel side, and pass only the relative
delta in cfg_timeout_ns. Userspace then only uses mono_ns() for elapsed
time, which is fine. With that change, all runs pass in 0.13s with
offsets of -1s and +2s, and 20/20 without a namespace.

The change is in
0001-fixup-test-add-BPF-event-loop-timeout-test.patch, meant to be
folded into a v2. It has no Signed-off-by, since it's meant to be
folded in.

Nothing else I'd count as a real problem. bpf_defs.h growing
iou_loop_params doesn't affect nops/cp, which only touch cq_wait_idx.
The test goes through runtests via bpf_test_srcs.
- Reading wait_res at offset 16 is allowed. bpf_io_btf_struct_access()
  only applies to writes.
- The -EACCES skip means a verifier regression that rejects these
  writes would show up as a skip, not a failure. I don't see a cleaner
  probe for this, so I wouldn't hold the patch for it.

Attachments: 0001-fixup-test-add-BPF-event-loop-timeout-test.patch,
timens.txt (the failing runs), fixed.txt (runs with the fixup).

-- 
Jens Axboe

--------------w6AEurlbUcSmlpNXCIQ0Af5v
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-fixup-test-add-BPF-event-loop-timeout-test.patch"
Content-Disposition: attachment;
 filename="0001-fixup-test-add-BPF-event-loop-timeout-test.patch"
Content-Transfer-Encoding: base64

RnJvbSA0ZmFlZWQyYzhlNTBmMmFiNTBjY2ZlMzI0OTk2ODI2YmRlMTNiZDhjIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiByZXZpZXcgYWdlbnQgPG5vcmVwbHlAcjc2MjU+CkRh
dGU6IFdlZCwgMTYgRGVjIDIwMjYgMDI6NDc6MDEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBm
aXh1cCEgdGVzdDogYWRkIEJQRiBldmVudCBsb29wIHRpbWVvdXQgdGVzdAoKQ29tcHV0ZSB0
aGUgZGVhZGxpbmVzIGluIHRoZSBCUEYgcHJvZ3JhbSBmcm9tIGJwZl9rdGltZV9nZXRfbnMo
KSwgc28KdGhleSBhcmUgb24gdGhlIGhvc3QgQ0xPQ0tfTU9OT1RPTklDIHRoZSBrZXJuZWwg
Y29tcGFyZXMgYWdhaW5zdC4KVXNlcnNwYWNlIENMT0NLX01PTk9UT05JQyBjYW4gYmUgb2Zm
c2V0IGJ5IGEgdGltZSBuYW1lc3BhY2UsIHdoaWNoIG1hZGUKdGhlIHRlc3QgZmFpbCAob2Zm
c2V0IDwgMCkgb3Igd2FpdCBtdWNoIGxvbmdlciB0aGFuIGludGVuZGVkICg+IDApLgotLS0K
IHRlc3QvYnBmLXByb2dzL2xvb3BfdGltZW91dC5icGYuYyB8IDEyICsrKysrKysrLS0tLQog
dGVzdC9icGZfbG9vcF90aW1lb3V0LmMgICAgICAgICAgIHwgIDcgKysrLS0tLQogMiBmaWxl
cyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL3Rlc3QvYnBmLXByb2dzL2xvb3BfdGltZW91dC5icGYuYyBiL3Rlc3QvYnBmLXByb2dz
L2xvb3BfdGltZW91dC5icGYuYwppbmRleCA1ZmZhZGJkMy4uMDQxMGNiZDkgMTAwNjQ0Ci0t
LSBhL3Rlc3QvYnBmLXByb2dzL2xvb3BfdGltZW91dC5icGYuYworKysgYi90ZXN0L2JwZi1w
cm9ncy9sb29wX3RpbWVvdXQuYnBmLmMKQEAgLTExLDYgKzExLDcgQEAgZW51bSB7CiAKIF9f
dTMyIGNmZ19tb2RlOwogX191MzIgY2ZnX2NxX3dhaXRfaWR4OworLyogcmVsYXRpdmUgdG8g
YnBmX2t0aW1lX2dldF9ucygpLCB0aGUgcmluZydzIChob3N0KSBDTE9DS19NT05PVE9OSUMg
Ki8KIF9fdTY0IGNmZ190aW1lb3V0X25zOwogCiBfX3UzMiBvdXRfc3RlcHM7CkBAIC0yOSw3
ICszMCwxMCBAQCBpbnQgQlBGX1BST0cobG9vcF90aW1lb3V0X3N0ZXAsIHN0cnVjdCBpb19y
aW5nX2N0eCAqcmluZywKIAkJaWYgKHN0ZXAgPT0gMCkgewogCQkJbHAtPmNxX3dhaXRfaWR4
ID0gY2ZnX2NxX3dhaXRfaWR4OwogCQkJbHAtPmZsYWdzID0gMDsKLQkJCWxwLT50aW1lb3V0
X25zID0gY2ZnX3RpbWVvdXRfbnM7CisJCQlpZiAoY2ZnX21vZGUgPT0gVEVTVF9BQlNfUEFT
VCkKKwkJCQlscC0+dGltZW91dF9ucyA9IDE7CisJCQllbHNlCisJCQkJbHAtPnRpbWVvdXRf
bnMgPSBicGZfa3RpbWVfZ2V0X25zKCkgKyBjZmdfdGltZW91dF9uczsKIAkJCXJldHVybiBJ
T1VfTE9PUF9DT05USU5VRTsKIAkJfQogCQlvdXRfd2FpdF9yZXNfc3RlcDEgPSBscC0+d2Fp
dF9yZXM7CkBAIC00MCw3ICs0NCw3IEBAIGludCBCUEZfUFJPRyhsb29wX3RpbWVvdXRfc3Rl
cCwgc3RydWN0IGlvX3JpbmdfY3R4ICpyaW5nLAogCQlpZiAoc3RlcCA9PSAwKSB7CiAJCQls
cC0+Y3Ffd2FpdF9pZHggPSBjZmdfY3Ffd2FpdF9pZHg7CiAJCQlscC0+ZmxhZ3MgPSAwOwot
CQkJbHAtPnRpbWVvdXRfbnMgPSBjZmdfdGltZW91dF9uczsKKwkJCWxwLT50aW1lb3V0X25z
ID0gYnBmX2t0aW1lX2dldF9ucygpICsgY2ZnX3RpbWVvdXRfbnM7CiAJCQlicGZfaW9fdXJp
bmdfc3VibWl0X3NxZXMocmluZywgMSk7CiAJCQlyZXR1cm4gSU9VX0xPT1BfQ09OVElOVUU7
CiAJCX0KQEAgLTUyLDEyICs1NiwxMiBAQCBpbnQgQlBGX1BST0cobG9vcF90aW1lb3V0X3N0
ZXAsIHN0cnVjdCBpb19yaW5nX2N0eCAqcmluZywKIAkJaWYgKHN0ZXAgPT0gMCkgewogCQkJ
bHAtPmNxX3dhaXRfaWR4ID0gY2ZnX2NxX3dhaXRfaWR4OwogCQkJbHAtPmZsYWdzID0gMDsK
LQkJCWxwLT50aW1lb3V0X25zID0gY2ZnX3RpbWVvdXRfbnM7CisJCQlscC0+dGltZW91dF9u
cyA9IGJwZl9rdGltZV9nZXRfbnMoKSArIGNmZ190aW1lb3V0X25zOwogCQkJcmV0dXJuIElP
VV9MT09QX0NPTlRJTlVFOwogCQl9CiAJCWlmIChzdGVwID09IDEpIHsKIAkJCW91dF93YWl0
X3Jlc19zdGVwMSA9IGxwLT53YWl0X3JlczsKLQkJCWxwLT50aW1lb3V0X25zID0gY2ZnX3Rp
bWVvdXRfbnMgKyA1MDAwMDAwMDBVTEw7CisJCQlscC0+dGltZW91dF9ucyA9IGJwZl9rdGlt
ZV9nZXRfbnMoKSArIDUwMDAwMDAwMFVMTDsKIAkJCWJwZl9pb191cmluZ19zdWJtaXRfc3Fl
cyhyaW5nLCAxKTsKIAkJCXJldHVybiBJT1VfTE9PUF9DT05USU5VRTsKIAkJfQpkaWZmIC0t
Z2l0IGEvdGVzdC9icGZfbG9vcF90aW1lb3V0LmMgYi90ZXN0L2JwZl9sb29wX3RpbWVvdXQu
YwppbmRleCA2YjhiYWEwMi4uYjYzZWJhMTUgMTAwNjQ0Ci0tLSBhL3Rlc3QvYnBmX2xvb3Bf
dGltZW91dC5jCisrKyBiL3Rlc3QvYnBmX2xvb3BfdGltZW91dC5jCkBAIC04Nyw3ICs4Nyw3
IEBAIGludCBtYWluKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAJdDAgPSBtb25vX25zKCk7
CiAJc2tlbC0+YnNzLT5jZmdfbW9kZSA9IFRFU1RfQUJTX0ZVVFVSRTsKIAlza2VsLT5ic3Mt
PmNmZ19jcV93YWl0X2lkeCA9ICpyaW5nLmNxLmt0YWlsICsgMTsKLQlza2VsLT5ic3MtPmNm
Z190aW1lb3V0X25zID0gdDAgKyA1MDAwMDAwMFVMTDsKKwlza2VsLT5ic3MtPmNmZ190aW1l
b3V0X25zID0gNTAwMDAwMDBVTEw7CiAJc2tlbC0+YnNzLT5vdXRfc3RlcHMgPSAwOwogCXNr
ZWwtPmJzcy0+b3V0X3dhaXRfcmVzX3N0ZXAxID0gMDsKIAlyZXQgPSBpb191cmluZ19lbnRl
cihyaW5nLnJpbmdfZmQsIDAsIDAsIElPUklOR19FTlRFUl9HRVRFVkVOVFMsIE5VTEwpOwpA
QCAtMTAzLDcgKzEwMyw2IEBAIGludCBtYWluKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAJ
dDAgPSBtb25vX25zKCk7CiAJc2tlbC0+YnNzLT5jZmdfbW9kZSA9IFRFU1RfQUJTX1BBU1Q7
CiAJc2tlbC0+YnNzLT5jZmdfY3Ffd2FpdF9pZHggPSAqcmluZy5jcS5rdGFpbCArIDE7Ci0J
c2tlbC0+YnNzLT5jZmdfdGltZW91dF9ucyA9IDFVTEw7CiAJc2tlbC0+YnNzLT5vdXRfc3Rl
cHMgPSAwOwogCXNrZWwtPmJzcy0+b3V0X3dhaXRfcmVzX3N0ZXAxID0gMDsKIAlyZXQgPSBp
b191cmluZ19lbnRlcihyaW5nLnJpbmdfZmQsIDAsIDAsIElPUklOR19FTlRFUl9HRVRFVkVO
VFMsIE5VTEwpOwpAQCAtMTIwLDcgKzExOSw3IEBAIGludCBtYWluKGludCBhcmdjLCBjaGFy
ICphcmd2W10pCiAJdDAgPSBtb25vX25zKCk7CiAJc2tlbC0+YnNzLT5jZmdfbW9kZSA9IFRF
U1RfRUFSTFlfQ1FFOwogCXNrZWwtPmJzcy0+Y2ZnX2NxX3dhaXRfaWR4ID0gKnJpbmcuY3Eu
a3RhaWwgKyAxOwotCXNrZWwtPmJzcy0+Y2ZnX3RpbWVvdXRfbnMgPSB0MCArIDUwMDAwMDAw
MFVMTDsKKwlza2VsLT5ic3MtPmNmZ190aW1lb3V0X25zID0gNTAwMDAwMDAwVUxMOwogCXNr
ZWwtPmJzcy0+b3V0X3N0ZXBzID0gMDsKIAlza2VsLT5ic3MtPm91dF93YWl0X3Jlc19zdGVw
MSA9IC0xOwogCXJldCA9IGlvX3VyaW5nX2VudGVyKHJpbmcucmluZ19mZCwgMCwgMCwgSU9S
SU5HX0VOVEVSX0dFVEVWRU5UUywgTlVMTCk7CkBAIC0xMzcsNyArMTM2LDcgQEAgaW50IG1h
aW4oaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAlwcmVwX3RpbWVvdXRfc3FlKCZyaW5nLCAm
dHMyMCk7CiAJc2tlbC0+YnNzLT5jZmdfbW9kZSA9IFRFU1RfUkVTRVRfV0FJVF9SRVM7CiAJ
c2tlbC0+YnNzLT5jZmdfY3Ffd2FpdF9pZHggPSAqcmluZy5jcS5rdGFpbCArIDE7Ci0Jc2tl
bC0+YnNzLT5jZmdfdGltZW91dF9ucyA9IG1vbm9fbnMoKSArIDMwMDAwMDAwVUxMOworCXNr
ZWwtPmJzcy0+Y2ZnX3RpbWVvdXRfbnMgPSAzMDAwMDAwMFVMTDsKIAlza2VsLT5ic3MtPm91
dF9zdGVwcyA9IDA7CiAJc2tlbC0+YnNzLT5vdXRfd2FpdF9yZXNfc3RlcDEgPSAwOwogCXNr
ZWwtPmJzcy0+b3V0X3dhaXRfcmVzX3N0ZXAyID0gLTE7Ci0tIAoyLjU1LjAKCgo=
--------------w6AEurlbUcSmlpNXCIQ0Af5v
Content-Type: text/plain; charset=UTF-8; name="timens.txt"
Content-Disposition: attachment; filename="timens.txt"
Content-Transfer-Encoding: base64

Ny40LjAtcmM2KwphYnMgZnV0dXJlIGZhaWxlZDogcmV0PTAgd2FpdF9yZXM9LTYyIGR0PTBt
cwp0aW1lbnMgbW9ub3RvbmljIG9mZnNldCAtMXMgcmM9MSB0b29rIC4wMTE5MzUzNjJzCmFi
cyBmdXR1cmUgZmFpbGVkOiByZXQ9MCB3YWl0X3Jlcz0tNjIgZHQ9MG1zCnRpbWVucyBtb25v
dG9uaWMgb2Zmc2V0IC0xcyByYz0xIHRvb2sgLjAxMTU1NjQyN3MKYWJzIGZ1dHVyZSBmYWls
ZWQ6IHJldD0wIHdhaXRfcmVzPS02MiBkdD0wbXMKdGltZW5zIG1vbm90b25pYyBvZmZzZXQg
LTFzIHJjPTEgdG9vayAuMDExMDM4NjUycwp0aW1lbnMgbW9ub3RvbmljIG9mZnNldCAycyBy
Yz0wIHRvb2sgNC4xMzI4MDI4MDZzCnRpbWVucyBtb25vdG9uaWMgb2Zmc2V0IDJzIHJjPTAg
dG9vayA0LjEzMzQ1OTYxMHMKdGltZW5zIG1vbm90b25pYyBvZmZzZXQgMnMgcmM9MCB0b29r
IDQuMTMzMTcxNTgxcwoK
--------------w6AEurlbUcSmlpNXCIQ0Af5v
Content-Type: text/plain; charset=UTF-8; name="fixed.txt"
Content-Disposition: attachment; filename="fixed.txt"
Content-Transfer-Encoding: base64

Ny40LjAtcmM2KwpwbGFpbiByYz0wCnBsYWluIHJjPTAKcGxhaW4gcmM9MApwbGFpbiByYz0w
CnBsYWluIHJjPTAKcGxhaW4gcmM9MApwbGFpbiByYz0wCnBsYWluIHJjPTAKcGxhaW4gcmM9
MApwbGFpbiByYz0wCnBsYWluIHJjPTAKcGxhaW4gcmM9MApwbGFpbiByYz0wCnBsYWluIHJj
PTAKcGxhaW4gcmM9MApwbGFpbiByYz0wCnBsYWluIHJjPTAKcGxhaW4gcmM9MApwbGFpbiBy
Yz0wCnBsYWluIHJjPTAKdGltZW5zIG9mZnNldCAtMXMgcmM9MCB0b29rIC4xMzM3MTgzNTNz
CnRpbWVucyBvZmZzZXQgLTFzIHJjPTAgdG9vayAuMTMzMjA4NDk5cwp0aW1lbnMgb2Zmc2V0
IC0xcyByYz0wIHRvb2sgLjEzMzM1Mjc2OHMKdGltZW5zIG9mZnNldCAycyByYz0wIHRvb2sg
LjEzMjY1ODQ3NHMKdGltZW5zIG9mZnNldCAycyByYz0wIHRvb2sgLjEzMzI1NzU5OXMKdGlt
ZW5zIG9mZnNldCAycyByYz0wIHRvb2sgLjEzMjMzMTQ5OHMKCg==

--------------w6AEurlbUcSmlpNXCIQ0Af5v--
